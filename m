From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] smap: init at 0.1.12
Date: Mon, 06 Jan 2025 10:33:05 +0000
Message-ID: <371146.rc1903984475@nixpkgs.nixlore.dev>
In-Reply-To: <371146.patch.dfd39d53fd26@nixpkgs.nixlore.dev>
References: <371146@nixpkgs.nixlore.dev> <371146.patch.dfd39d53fd26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371146#discussion_r1903984475
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7010,7 +7010,10 @@
>      github = "ethancedwards8";
>      githubId = 60861925;
>      name = "Ethan Carter Edwards";
> -    keys = [ { fingerprint = "0E69 0F46 3457 D812 3387  C978 F93D DAFA 26EF 2458"; } ];
> +    keys = [
> +      { fingerprint = "0E69 0F46 3457 D812 3387  C978 F93D DAFA 26EF 2458"; }
> +      { fingerprint = "2E51 F618 39D1 FA94 7A73  00C2 34C0 4305 D581 DBFE"; }
> +    ];

Committed by accident? Or why are you removing their key?
