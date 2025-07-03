From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.google-cloud-documentai: init at 3.1.0
Date: Thu, 03 Jul 2025 20:04:05 +0000
Message-ID: <376392.rc2183663372@nixpkgs.nixlore.dev>
In-Reply-To: <376392.patch.fcf82f790ff4@nixpkgs.nixlore.dev>
References: <376392@nixpkgs.nixlore.dev> <376392.patch.fcf82f790ff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376392#discussion_r2183663372
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -632,6 +632,12 @@
> [...]
>      name = "Adrian Gunnar Lauterer";
>    };
> +  AdrienLemaire = {
> +    email = "lemaire.adrien@gmail.com";
> +    github = "AdrienLemaire";
> +    githubId = 260983;
> +    name = "Adrien Lemaire";
> +  };

According to the contribution guidelines, this needs to be split in a separate commit before the package init commit.

See https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer
