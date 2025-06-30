From: "Soveu" <Soveu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: refresh package
Date: Mon, 30 Jun 2025 08:51:40 +0000
Message-ID: <421185.rc2174562993@nixpkgs.nixlore.dev>
In-Reply-To: <421185.rc2174555892@nixpkgs.nixlore.dev>
References: <421185@nixpkgs.nixlore.dev> <421185.rc2174555892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421185#discussion_r2174562993
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
> @@ -1,300 +1,143 @@
> [...]
> -    maintainers = with lib.maintainers; [
> -      cholli
> -      ulrikstrid
> -      maeve-oake
> -      leleuvilela
> -      bricklou
> -    ];
> +    maintainers = with lib.maintainers; [ Soveu ];

Hmm, then it is interesting why after update to 25.05 I got message that the package is unmaintained :thinking:
