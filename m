From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stripe-cli: 1.21.10 -> 1.22.0
Date: Thu, 12 Dec 2024 08:17:49 +0000
Message-ID: <361049.rc1881575557@nixpkgs.nixlore.dev>
In-Reply-To: <361049.rc1881018737@nixpkgs.nixlore.dev>
References: <361049@nixpkgs.nixlore.dev> <361049.rc1881018737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361049#discussion_r1881575557
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stripe-cli/package.nix b/pkgs/by-name/st/stripe-cli/package.nix
> @@ -2,13 +2,13 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "stripe";
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-L2ydkrm2foSIh67LsMYNvV53Hdj9TdV7C4tKeHe+AK0=";
> +    hash = "sha256-h5Q9+WoMJ5swmyL4GIiWZ9HDnr/w23iBVtp4EQ1yYn0=";
>    };
>    vendorHash = "sha256-TuxYJ3u4/5PJYRoRgom+M1au9XerZ+vj9X3jUWTPM58=";

As am I 🙂

I took the liberty of adding a minor changes that removes the use of `pname` for the `repo` attribute.
