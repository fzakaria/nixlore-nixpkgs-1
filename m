From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomarkdoc: init at 1.1.0
Date: Tue, 16 Jan 2024 01:11:40 +0000
Message-ID: <279440.rc1452833691@nixpkgs.nixlore.dev>
In-Reply-To: <279440.patch.ebc297879d8f@nixpkgs.nixlore.dev>
References: <279440@nixpkgs.nixlore.dev> <279440.patch.ebc297879d8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279440#discussion_r1452833691
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2744,6 +2744,12 @@
> [...]
>      name = "brokenpip3";
>    };
> +  brpaz = {
> +    email = "oss@brunopaz.dev";
> +    github = "brpaz";
> +    githubId = 184563;
> +    name = "Bruno Paz";
> +  };

this should be it's own commit called `maintainers: add brpaz`
