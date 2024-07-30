From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` (or `nixos-rebuild switch`) fails to start kanata when enabling `services.kanata` for the first time, a second run of `nixos-rebuild switch` succeeds
Date: Tue, 30 Jul 2024 22:10:10 +0000
Message-ID: <317282.c2259292958@nixpkgs.nixlore.dev>
In-Reply-To: <317282@nixpkgs.nixlore.dev>
References: <317282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317282#issuecomment-2259292958
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this a race condition?

For people having this issue, do you enable kanata without a reboot using commands like `nixos-rebuild test` or `nixos-rebuild switch`?  And is `hardware.uinput.enable = false` before you enable kanata?  You can check the value of a NixOS option in the `nix repl`.
