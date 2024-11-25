From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lockbook: init at 0.9.15
Date: Mon, 25 Nov 2024 15:20:17 +0000
Message-ID: <358794.rc1856802518@nixpkgs.nixlore.dev>
In-Reply-To: <358794.patch.6d0eadc43951@nixpkgs.nixlore.dev>
References: <358794@nixpkgs.nixlore.dev> <358794.patch.6d0eadc43951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358794#discussion_r1856802518
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -16771,6 +16771,11 @@
>      githubId = 33826198;
>      name = "Philipp Arras";
>    };
> +  parth = {
> +    github = "parth";
> +    githubId = 821972;
> +    name = "Parth Mehrotra";
> +  };

Please separate this into another commit that precedes the main one, titled `maintainers: add parth`
