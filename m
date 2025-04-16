From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trakkr: init at 0.1.7
Date: Wed, 16 Apr 2025 20:19:37 +0000
Message-ID: <386708.r2773744818@nixpkgs.nixlore.dev>
In-Reply-To: <386708@nixpkgs.nixlore.dev>
References: <386708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386708#pullrequestreview-2773744818
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

So this does build now, but it still doesnt work.

I started Trakkr, and it gave me the following error messages in the terminal followed by a blank application window.
```
Error occurred in handler for 'get-mission-details': TypeError [ERR_INVALID_ARG_TYPE]: The "path" argument must be of type string. Received undefined
    at Object.join (node:path:1269:7)
    at sortJournal (/nix/store/nyg80059ypl1psx1g7sq3kvpvqbfrfcs-trakkr-0.1.7/share/lib/Trakkr/resources/app.asar/electron/events/journal.js:28:48)
    at getMissionDetails (/nix/store/nyg80059ypl1psx1g7sq3kvpvqbfrfcs-trakkr-0.1.7/share/lib/Trakkr/resources/app.asar/electron/events/mission.js:5:29)
    at /nix/store/nyg80059ypl1psx1g7sq3kvpvqbfrfcs-trakkr-0.1.7/share/lib/Trakkr/resources/app.asar/electron/main.js:132:12
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:87039)
    at WebContents.emit (node:events:518:28) {
  code: 'ERR_INVALID_ARG_TYPE'
}
Error occurred in handler for 'get-mission-details': TypeError [ERR_INVALID_ARG_TYPE]: The "path" argument must be of type string. Received undefined
    at Object.join (node:path:1269:7)
    at sortJournal (/nix/store/nyg80059ypl1psx1g7sq3kvpvqbfrfcs-trakkr-0.1.7/share/lib/Trakkr/resources/app.asar/electron/events/journal.js:28:48)
    at getMissionDetails (/nix/store/nyg80059ypl1psx1g7sq3kvpvqbfrfcs-trakkr-0.1.7/share/lib/Trakkr/resources/app.asar/electron/events/mission.js:5:29)
    at /nix/store/nyg80059ypl1psx1g7sq3kvpvqbfrfcs-trakkr-0.1.7/share/lib/Trakkr/resources/app.asar/electron/main.js:132:12
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:87039)
    at WebContents.emit (node:events:518:28) {
  code: 'ERR_INVALID_ARG_TYPE'
}
No journal files found
Error occurred in handler for 'get-mission-details': TypeError [ERR_INVALID_ARG_TYPE]: The "path" argument must be of type string. Received undefined
    at Object.join (node:path:1269:7)
    at sortJournal (/nix/store/nyg80059ypl1psx1g7sq3kvpvqbfrfcs-trakkr-0.1.7/share/lib/Trakkr/resources/app.asar/electron/events/journal.js:28:48)
    at getMissionDetails (/nix/store/nyg80059ypl1psx1g7sq3kvpvqbfrfcs-trakkr-0.1.7/share/lib/Trakkr/resources/app.asar/electron/events/mission.js:5:29)
    at /nix/store/nyg80059ypl1psx1g7sq3kvpvqbfrfcs-trakkr-0.1.7/share/lib/Trakkr/resources/app.asar/electron/main.js:132:12
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:87039)
    at WebContents.emit (node:events:518:28) {
  code: 'ERR_INVALID_ARG_TYPE'
}
```
