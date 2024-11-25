From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typespec: init at 0.64.0
Date: Mon, 25 Nov 2024 15:01:17 +0000
Message-ID: <359016.rc1856769400@nixpkgs.nixlore.dev>
In-Reply-To: <359016.patch.6184410b2e9e@nixpkgs.nixlore.dev>
References: <359016@nixpkgs.nixlore.dev> <359016.patch.6184410b2e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359016#discussion_r1856769400
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -16851,6 +16851,12 @@
> [...]
>      name = "Patrick Widmer";
>    };
> +  paukaifler = {
> +    email = "pau@kaifler.me";
> +    github = "PauKaifler";
> +    githubId = 81905706;
> +    name = "Pau Kaifler";
> +  };

Please separate this into another commit titled `maintainers: add paukaifler`, and placed before the main commit
