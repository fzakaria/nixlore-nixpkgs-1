From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnsprcy : 0.2.0 -> 0.3.2
Date: Tue, 01 Apr 2025 08:13:52 +0000
Message-ID: <395109.rc2022372410@nixpkgs.nixlore.dev>
In-Reply-To: <395109.patch.78896ddbfec5@nixpkgs.nixlore.dev>
References: <395109@nixpkgs.nixlore.dev> <395109.patch.78896ddbfec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395109#discussion_r2022372410
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -17728,6 +17728,12 @@
> [...]
>      name = "oluceps";
>    };
> +  oluchitheanalyst = {
> +    name = "ndukauba maryjane oluchi";
> +    email = "ndukauba.oluchi2000@gmail.com";
> +    github = "oluchitheanalyst";
> +    githubId = 152318870;
> +  };

Adding yourself to the maintainers list needs to be in its own commit (see the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)):

> When adding yourself as maintainer in the same pull request, make a separate commit with the message maintainers: add <handle>. Add the commit before those making changes to the package or module. See [Nixpkgs Maintainers](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) for details.
