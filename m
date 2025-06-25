From: "doolphin" <doolphin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onlykey: fails to launch on x86_64 linux
Date: Wed, 25 Jun 2025 01:10:52 +0000
Message-ID: <386751.c3002287065@nixpkgs.nixlore.dev>
In-Reply-To: <386751@nixpkgs.nixlore.dev>
References: <386751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386751#issuecomment-3002287065
X-GitHub-Login: doolphin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here, hyprland, gnome-keyring, logs have this error:

`[17909:17909:0624/190328.281153:INFO:CONSOLE(1913)] "Error handling response: TypeError: Cannot read properties of undefined (reading 'forEach')
    at chrome-extension://nfpndpbhghilimkkddenamghncggadmg/scripts/onlyKey/OnlyKeyWizard.js:4:15", source: chrome-extension://nfpndpbhghilimkkddenamghncggadmg/app.html (1913)
[17909:17909:0624/190328.281390:INFO:CONSOLE(1913)] "Unchecked runtime.lastError: Operation failed because PasswordsPrivateDelegate wasn't created.", source: chrome-extension://nfpndpbhghilimkkddenamghncggadmg/app.html (1913)`
