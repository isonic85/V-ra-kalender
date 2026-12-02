# Vår skiftkalender — version 1

## Testa och publicera
1. Packa upp ZIP-filen. Öppna index.html i en webbläsare för ett lokalt test (lokal lagring via file:// varierar mellan webbläsare). Alternativt kör `python -m http.server 8000` i mappen och öppna http://localhost:8000.
2. Skapa ett publikt repository på GitHub, exempelvis skiftkalender. Ladda upp alla filer i denna mapp direkt i repots rot. Inga personliga scheman eller exporter ska laddas upp.
3. Settings → Pages → Deploy from a branch → main → / (root) → Save. Öppna adressen GitHub visar när publiceringen är klar.
4. På iPhone: öppna adressen i Safari → Dela → Lägg till på hemskärmen. Offlinecache kräver HTTPS och en lyckad första laddning.

## Lägg in scheman
Under Rotation: välj första arbetsdag och 2–3, 2–4 eller egen rotation. Under Särbo: välj startdatum och antal veckor, fyll i dagarna och spara. Okända dagar visas som streck, inte ledighet. Nya perioder gäller från startdatum till nästa sparade period. Tryck på kalenderdag för undantag. Semester räknas som ledighet; resdag räknas inte som ledighet. Årsöversikt finns under År. Exportera regelbundet under Inställningar.

## Privat synk via Supabase (valfritt)
1. Skapa ett nytt dedikerat projekt på supabase.com. Under Authentication → Users, skapa två användare med e-post och starka lösenord, bekräfta dem. Stäng av publik registrering i auth-inställningarna.
2. Kopiera båda användarnas UUID. Öppna supabase.sql och ersätt REPLACE_UUID_1 och REPLACE_UUID_2 med dessa. Kör hela SQL-filen en gång i SQL Editor. RLS begränsar åtkomst till de två kontona. Testa med ett obehörigt konto innan riktiga scheman läggs in.
3. Kopiera projektets URL och publika publishable key (eller äldre anon key) till config.js. Använd aldrig service_role eller secret key. Publicera ändringen på GitHub.
4. Logga in under Inställningar. På första telefonen, ladda upp den färdiga lokala kalendern. På andra telefonen, logga in och välj Hämta kalender. Hämta före ändringar och ladda upp efteråt. Versionskontroll hindrar att en känd nyare molnversion skrivs över; första uppladdningen efter inloggning kräver uttrycklig bekräftelse. Vid konflikt, exportera lokal kopia innan hämtning och återför ändringarna manuellt.

## Begränsningar
Synk är manuell, inte automatisk. Sessionen sparas inte över omladdning. Offlineändringar sparas lokalt. Ingen automatisk sammanslagning av konflikter. Appen är inte verifierad på fysisk iPhone eller mot ett aktivt Supabase-projekt. Radera inte webbläsardata utan säkerhetskopia. Vid uppdatering av appen, höj CACHE-versionen i sw.js. Gratisnivåer hos externa tjänster kan ändras.

## Version 1.2 – arbetstider
Välj pass i Särbo, välj sedan Tider och tryck på respektive arbetsdag. Spara turnusen. Tider upprepas med schemat. I kalendern kan du trycka på en dag och kryssa i Ändra arbetstid för denna dag. Äldre scheman fungerar utan tider. Exportera säkerhetskopia före uppdatering.


## Version 1.3
Välj Dag eller Kväll och tryck på ett datum: tidsdialogen öppnas direkt. Senast sparade tid för respektive pass föreslås på samma enhet. Avbryt lämnar dagen oförändrad. Natt kan inte väljas för nya pass; äldre sparade nattpass bevaras.

## Kalenderexport (1.4)
Under Inställningar väljer du schema och datumintervall och exporterar en ICS-fil. Öppna filen i kalendern eller skicka den till dig själv via Mail om direktimport saknas. Använd en separat kalender och ersätt gamla importer för att undvika dubbletter. Exporten är en ögonblicksbild, inte en prenumeration. Arbetstider använder Europe/Oslo; pass utan tider blir heldagshändelser.

## Version 1.5
Visuell uppdatering, neutralare benämningar och ikonbaserad navigering. Befintlig datamodell och synkronisering är oförändrade. Vid uppdatering, behåll din config.js.

## Version 1.6
Flikarna Rotation och Turnus heter nu Niklas och Petra. Namnen visas även i dagsredigering och kalenderexport. Befintliga data och inställningar ändras inte.

## Version 1.7
Svep i månadskalendern för att byta månad. Spara snabbval för dag/kväll i tidsdialogen. Anteckningar sparas per datum via kalendern; töm texten för att ta bort. Snabbval och anteckningar ingår i JSON och manuell molnsynk, inte ICS-export. Uppdatera båda enheterna före synk.

### Version 1.8
Anteckningsikon med förklaring i kalendern. Datumredigering med snabbknappar istället för rullgardinsmenyer och arbetstider visas vid behov.
