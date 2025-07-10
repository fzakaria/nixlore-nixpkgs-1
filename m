From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] maplestory-cursor: init at 1.0.0
Date: Thu, 10 Jul 2025 00:54:57 +0000
Message-ID: <423912.rc2196272524@nixpkgs.nixlore.dev>
In-Reply-To: <423912.r3003495428@nixpkgs.nixlore.dev>
References: <423912@nixpkgs.nixlore.dev> <423912.r3003495428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423912#discussion_r2196272524
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14285,6 +14285,12 @@
> [...]
>      name = "Nathaniel Baxter";
>    };
> +  liam-w = {
> +    email = "liam.weitzel2@gmail.com";
> +    github = "Liam-Weitzel";
> +    githubId = 22010764;
> +    name = "Liam Weitzel";
> +  };

[how-to-become-a-maintainer](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer)

Split into a separate commit. Use the following commit message: `maintainers: add <name>`
Note that this commit must precede the package commit
