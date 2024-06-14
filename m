From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: disabling KDE Wallet (via KDE Settings) causes Chromium/Electron Apps to freeze/crash
Date: Fri, 14 Jun 2024 13:09:01 +0000
Message-ID: <319353.c2168010256@nixpkgs.nixlore.dev>
In-Reply-To: <319353@nixpkgs.nixlore.dev>
References: <319353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319353#issuecomment-2168010256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could think that Electron just assumes that kwallet is enabled and waits for it. Not sure if electron has some arguments to disable it. I think Chromium has some, to enable support.

The easiest fix would be to just keep it enabled.

Plasma 5 is kinda on our EOL list and doesn't get so much love anymore.
