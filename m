From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-i2c: init at 0-unstable-2024-12-16
Date: Fri, 28 Feb 2025 21:52:54 +0000
Message-ID: <371679.rc1976048593@nixpkgs.nixlore.dev>
In-Reply-To: <371679.patch.887522a52168@nixpkgs.nixlore.dev>
References: <371679@nixpkgs.nixlore.dev> <371679.patch.887522a52168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371679#discussion_r1976048593
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -22979,6 +22979,12 @@
> [...]
>      name = "Thane Gill";
>    };
> +  thardin = {
> +    email = "th020394@gmail.com";
> +    github = "Tyler-Hardin";
> +    githubId = 5404976;
> +    name = "Tyler Hardin";
> +  };

Please put this in a separate, first commit.

See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions for details.
