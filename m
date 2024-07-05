From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Init: chromium-bin
Date: Fri, 05 Jul 2024 07:57:06 +0000
Message-ID: <324701.rc1666469087@nixpkgs.nixlore.dev>
In-Reply-To: <324701.patch.ee482c089a30@nixpkgs.nixlore.dev>
References: <324701@nixpkgs.nixlore.dev> <324701.patch.ee482c089a30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324701#discussion_r1666469087
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium-bin/default.nix b/pkgs/applications/networking/browsers/chromium-bin/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +      arch = "Mac";
> +      sha256 = "sha256-YVUPCu7+lpKksITsBncif2fqoo08iJ/+dCwnoftHpm8=";
> +      version = "1171203";
> +    };
> +  };
> +  spec = specs.${stdenv.hostPlatform.system} or {
> +    arch = "";
> +    sha25 = "";

```suggestion
    sha256 = "";
```

or even better convert everything to use `hash` https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs-fetchers-fetchurl
