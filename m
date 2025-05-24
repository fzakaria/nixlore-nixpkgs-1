From: "KneeCapStealer" <KneeCapStealer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Corectrl can't find necesarry programs, I think it might be a spelling error in it's package script
Date: Sat, 24 May 2025 00:14:53 +0000
Message-ID: <410256.c2906075333@nixpkgs.nixlore.dev>
In-Reply-To: <410256@nixpkgs.nixlore.dev>
References: <410256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410256#issuecomment-2906075333
X-GitHub-Login: KneeCapStealer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a fork, and fixed the typo. It does fix the errors with vulkan and glxinfo, but it still doesn't work...
I still get the following error messages: 
```
[24-05-25 02:10:38.358][I] Ignoring QT_STYLE_OVERRIDE environment variable.
[24-05-25 02:10:38.369][I] No translation found for locale en_DK
[24-05-25 02:10:38.369][I] Using en_EN translation.
[24-05-25 02:10:38.739][W] Cannot start helper
[24-05-25 02:10:38.739][W] Initialization failed
[24-05-25 02:10:38.739][W] Exiting...
```
What to do?

Edit: The package was compiled by running `nix run nixpkgs#nixpkgs-review -- rev HEAD`, and then `corectrl` in terminal
