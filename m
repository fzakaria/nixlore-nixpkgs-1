From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osc: init at 0.4.7
Date: Fri, 28 Feb 2025 21:18:08 +0000
Message-ID: <380765.rc1976019109@nixpkgs.nixlore.dev>
In-Reply-To: <380765.patch.4abc8841bb6d@nixpkgs.nixlore.dev>
References: <380765@nixpkgs.nixlore.dev> <380765.patch.4abc8841bb6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380765#discussion_r1976019109
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9107,6 +9107,12 @@
> [...]
>      name = "Harrison Thorne";
>    };
> +  harryposner = {
> +    email = "nixpkgs@harryposner.com";
> +    github = "harryposner";
> +    githubId = 23534120;
> +    name = "Harry Posner";
> +  };

Please add yourself to the maintainer list in a separate commit.

See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions for details.
