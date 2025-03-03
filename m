From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-desktop: init at 1.7.10
Date: Mon, 03 Mar 2025 07:48:54 +0000
Message-ID: <386162.c2693534056@nixpkgs.nixlore.dev>
In-Reply-To: <386162@nixpkgs.nixlore.dev>
References: <386162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386162#issuecomment-2693534056
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yuyuyureka It builds and runs fine for me, but I can't play back videos taken on iPhones. Is there a way to bundle/include the necessary codes in the build?

I'm also seeing this error message in the console, even though it seems to run fine:
```
[nix-shell:~/.cache/nixpkgs-review/pr-386162-1]$ ente-desktop 
strict mode: missing type "object" for keyword "properties" at "#/properties/windowBounds" (strictTypes)
[error] Failed to check for updates
Error occurred in handler for 'saveMasterKeyB64': Error: Error while encrypting the text provided to safeStorage.encryptString. Encryption is not available.
    at saveMasterKeyB64 (/nix/store/jfjxc1akpcrkqnjn05cd72hh5iq0dr88-ente-desktop-1.7.10/share/ente-desktop/resources/app.asar/app/main/services/store.js:30:45)
    at /nix/store/jfjxc1akpcrkqnjn05cd72hh5iq0dr88-ente-desktop-1.7.10/share/ente-desktop/resources/app.asar/app/main/ipc.js:57:97
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:87415)
    at WebContents.emit (node:events:518:28)
```
Feel free to add me as maintainer aswell.
