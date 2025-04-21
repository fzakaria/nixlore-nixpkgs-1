From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gel: 7.0.3 -> 7.2.0
Date: Mon, 21 Apr 2025 03:20:39 +0000
Message-ID: <400314.c2817548886@nixpkgs.nixlore.dev>
In-Reply-To: <400314@nixpkgs.nixlore.dev>
References: <400314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400314#issuecomment-2817548886
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With the suggestion below, build fails (nix log /nix/store/b59mdmwwi6qvy0h2s5ff1p2kg34jiyfv-gel-7.2.0.drv):
> ```
> @nix { "action": "setPhase", "phase": "installPhase" }
> Executing cargoInstallHook
> mv: cannot stat '/nix/store/j1lg4s6902wndagxgclab7hqid3cakdr-gel-7.2.0/bin/edgedb': No such file or directory
> ```
> 
> Maybe they got rid of edgedb for good and `postInstall` can be removed.

I'll push fix after 1~2 hours.
