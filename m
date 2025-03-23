From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdns: init at 1.4.0
Date: Sun, 23 Mar 2025 23:02:59 +0000
Message-ID: <392530.rc2009283543@nixpkgs.nixlore.dev>
In-Reply-To: <392530.patch.2e3da192f26d@nixpkgs.nixlore.dev>
References: <392530@nixpkgs.nixlore.dev> <392530.patch.2e3da192f26d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392530#discussion_r2009283543
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdns/package.nix b/pkgs/by-name/sd/sdns/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "sdns";
> +  version = "1.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "semihalev";
> +    repo = finalAttrs.pname;
> +    rev = "refs/tags/v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
