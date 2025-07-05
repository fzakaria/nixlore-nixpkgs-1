From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloud-ddns: init package and module
Date: Sat, 05 Jul 2025 18:21:37 +0000
Message-ID: <422757.rc2187546594@nixpkgs.nixlore.dev>
In-Reply-To: <422757.patch.d778918ada18@nixpkgs.nixlore.dev>
References: <422757@nixpkgs.nixlore.dev> <422757.patch.d778918ada18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422757#discussion_r2187546594
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloud-ddns/package.nix b/pkgs/by-name/cl/cloud-ddns/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "cloud-ddns";
> +  version = "0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "jason-m";
> +    repo = "cloud-ddns";
> +    tag = "v{finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
