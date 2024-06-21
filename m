From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opengfw: init at 0.4.0 (+NixOS module)
Date: Fri, 21 Jun 2024 10:26:42 +0000
Message-ID: <290008.rc1648772743@nixpkgs.nixlore.dev>
In-Reply-To: <290008.patch.acc3e4e67816@nixpkgs.nixlore.dev>
References: <290008@nixpkgs.nixlore.dev> <290008.patch.acc3e4e67816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290008#discussion_r1648772743
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengfw/package.nix b/pkgs/by-name/op/opengfw/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "opengfw";
> +  version = "0.4.0";
> +
> +  CGO_ENABLED = 0;
> +  vendorHash = "sha256-F8jTvgxOhOGVtl6B8u0xAIvjNwVjBtvAhApzjIgykpY=";
> +  src = fetchFromGitHub {
> +    owner = "apernet";
> +    repo = pname;

```suggestion
    repo = "opengfw";
```
