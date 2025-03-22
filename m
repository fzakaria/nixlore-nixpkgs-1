From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofaxip: init at 1.4-2
Date: Sat, 22 Mar 2025 16:10:39 +0000
Message-ID: <391990.rc2008805501@nixpkgs.nixlore.dev>
In-Reply-To: <391990.patch.ee98c16f27a6@nixpkgs.nixlore.dev>
References: <391990@nixpkgs.nixlore.dev> <391990.patch.ee98c16f27a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391990#discussion_r2008805501
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gofaxip/package.nix b/pkgs/by-name/go/gofaxip/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildGoModule rec {
> +  pname = "gofaxip";
> +  version = "1.4-2";
> +
> +  src = fetchFromGitHub {
> +    owner = "gonicus";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
