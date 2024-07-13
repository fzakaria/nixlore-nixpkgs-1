From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-macos: init at 10.15.2-265540
Date: Sat, 13 Jul 2024 13:23:56 +0000
Message-ID: <326770.c2226902374@nixpkgs.nixlore.dev>
In-Reply-To: <326770@nixpkgs.nixlore.dev>
References: <326770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326770#issuecomment-2226902374
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implemented the first batch of fixes:
- Review comments
- Disable automatic auto-update via Info.plist patching

Next steps:
- Add a `passthru.updateScript` that updates the derivation using the Sparkle `versions.xml` file

https://osx.telegram.org/updates/versions.xml
