From: "TheAwesome98-Real" <TheAwesome98-Real@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: 1.20.5+ of minecraft (java 21) cannot locate libpipewire-0.3.so.0 (openal)
Date: Sat, 27 Jul 2024 13:51:22 +0000
Message-ID: <330154.c2254155177@nixpkgs.nixlore.dev>
In-Reply-To: <330154@nixpkgs.nixlore.dev>
References: <330154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330154#issuecomment-2254155177
X-GitHub-Login: TheAwesome98-Real
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you check for config for [services.pipewire.pulse.enable](https://search.nixos.org/options?channel=24.05&from=0&size=50&sort=relevance&type=packages&query=pipewire.pulse)?

yep, i have it

> Another workaround is to go to instance settings>workarounds and check "Use system installation of OpenAL."

i tried this before opening the issue but it caused the game not to open at all (i think it said the .so files were missing? i'll send a log later)
