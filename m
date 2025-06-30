From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: refresh package
Date: Mon, 30 Jun 2025 08:53:06 +0000
Message-ID: <421185.rc2174565858@nixpkgs.nixlore.dev>
In-Reply-To: <421185.patch.aadf162b280a@nixpkgs.nixlore.dev>
References: <421185@nixpkgs.nixlore.dev> <421185.patch.aadf162b280a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421185#discussion_r2174565858
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -23688,6 +23688,11 @@
>      githubId = 20756843;
>      name = "Sofi";
>    };
> +  Soveu = {
> +    name = "Soveu";
> +    github = "Soveu";
> +    githubId = 34382234;
> +  };

This should be in its own commit before the commit altering `microsoft-edge`. The commit should be called `maintainers: add Soveu` see https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer for more detail.
