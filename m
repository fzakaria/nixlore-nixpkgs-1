From: "clementpoiret" <clementpoiret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` (or `nixos-rebuild switch`) fails to start kanata when enabling `services.kanata` for the first time, a second run of `nixos-rebuild switch` succeeds
Date: Thu, 01 Aug 2024 06:33:38 +0000
Message-ID: <317282.c2262160391@nixpkgs.nixlore.dev>
In-Reply-To: <317282@nixpkgs.nixlore.dev>
References: <317282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317282#issuecomment-2262160391
X-GitHub-Login: clementpoiret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without reboot for me too, I can confirm that with a reboot kanata works if I remove `hardware.uinput.enable=true`, so yes, maybe kanata's service has been enabled before uinput? Anyway, a reboot solved everything :)
