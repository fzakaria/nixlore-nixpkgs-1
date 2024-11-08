From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaprompt: install man page
Date: Fri, 08 Nov 2024 08:28:22 +0000
Message-ID: <354424.rc1833924438@nixpkgs.nixlore.dev>
In-Reply-To: <354424@nixpkgs.nixlore.dev>
References: <354424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354424#discussion_r1833924438
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luaprompt/package.nix b/pkgs/by-name/lu/luaprompt/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  pname = "luaprompt";
> +  version = "0.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "dpapavas";
> +    repo = "luaprompt";
> +    rev = "v${version}";
> +    sha256 = "sha256-S6bzlIY1KlMK3wy01wGuRujGFgPxcNWmCaISQ87EBGs=";

```suggestion
    hash = "sha256-S6bzlIY1KlMK3wy01wGuRujGFgPxcNWmCaISQ87EBGs=";
```
