From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlock: init at 1.0.0
Date: Fri, 27 Sep 2024 17:30:23 +0000
Message-ID: <344896.rc1778941532@nixpkgs.nixlore.dev>
In-Reply-To: <344896.patch.c6e762d37c9d@nixpkgs.nixlore.dev>
References: <344896@nixpkgs.nixlore.dev> <344896.patch.c6e762d37c9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344896#discussion_r1778941532
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlock/package.nix b/pkgs/by-name/tl/tlock/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-O6erxzanSO5BjMnSSmn89w9SA+xyHhp0SSDkCk5hp8Y=";
> +    fetchSubmodules = true;
> +  };
> +
> +  vendorHash = "sha256-G402CigSvloF/SI9Wbcts/So1impMUH5kroxDD/KKew=";
> +
> +  doCheck = false;

```suggestion
  doCheck = false;
```
Do add a comment explaining why the checks won't pass.
