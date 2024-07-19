From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotree: init at 0.2.0
Date: Fri, 19 Jul 2024 19:58:18 +0000
Message-ID: <328387.rc1684922119@nixpkgs.nixlore.dev>
In-Reply-To: <328387.patch.9026772ba442@nixpkgs.nixlore.dev>
References: <328387@nixpkgs.nixlore.dev> <328387.patch.9026772ba442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328387#discussion_r1684922119
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotree/package.nix b/pkgs/by-name/go/gotree/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-sM4iEsobN4ZLVW2Nk1/lP5utsu8qaKIytxrOPK3/2nY=";
> +  };
> +
> +  goPackagePath = "github.com/elbachir-one/gt";
> +
> +  meta = {
> +    description = "gt is a tree-like program written in Go with a lot of features.";

I'd like to suggest to change the `meta.description` as follows to be more inline with the recommendations in [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)
```suggestion
    description = "Display a tree of files and directories";
```
