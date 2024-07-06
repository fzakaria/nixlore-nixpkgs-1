From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-autoshare: init at 1.0.0b6
Date: Sat, 06 Jul 2024 23:50:58 +0000
Message-ID: <310093.rc1667495452@nixpkgs.nixlore.dev>
In-Reply-To: <310093.patch.2ac5ea7729f4@nixpkgs.nixlore.dev>
References: <310093@nixpkgs.nixlore.dev> <310093.patch.2ac5ea7729f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310093#discussion_r1667495452
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-autoshare/package.nix b/pkgs/by-name/gi/git-autoshare/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  doCheck = false;
> +
> +  build-system = with python3Packages; [ setuptools-scm ];
> +  dependencies = with python3Packages; [ appdirs click pyyaml ];
> +
> +  meta = with lib; {
> +    description = "A git clone wrapper that automatically uses --reference to save disk space and download time.";
> +    homepage = "https://github.com/acsone/git-autoshare";

```suggestion
    homepage = "https://github.com/acsone/git-autoshare";
    changelog = "https://github.com/acsone/git-autoshare/releases/tag/${version}";
```
