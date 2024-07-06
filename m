From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-autoshare: init at 1.0.0b6
Date: Sat, 06 Jul 2024 23:49:58 +0000
Message-ID: <310093.rc1667495391@nixpkgs.nixlore.dev>
In-Reply-To: <310093.patch.2ac5ea7729f4@nixpkgs.nixlore.dev>
References: <310093@nixpkgs.nixlore.dev> <310093.patch.2ac5ea7729f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310093#discussion_r1667495391
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-autoshare/package.nix b/pkgs/by-name/gi/git-autoshare/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "sha256-F8wcAayIR6MH8e0cQSwFJn/AVSLG3tVil80APjcFG/0=";
> +  };
> +
> +  doCheck = false;
> +
> +  build-system = with python3Packages; [ setuptools-scm ];
> +  dependencies = with python3Packages; [ appdirs click pyyaml ];
> +

```suggestion

  doCheck = false;

```
a comment explaining why these are disabled would also be nice -- i'm guessing it's because they attempt to connect to github?
