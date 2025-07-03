From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcool-qingke-huangyou: init at 1.000
Date: Thu, 03 Jul 2025 08:43:28 +0000
Message-ID: <422006.rc2182216841@nixpkgs.nixlore.dev>
In-Reply-To: <422006.patch.c0452d2836e0@nixpkgs.nixlore.dev>
References: <422006@nixpkgs.nixlore.dev> <422006.patch.c0452d2836e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422006#discussion_r2182216841
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zc/zcool-qingke-huangyou/package.nix b/pkgs/by-name/zc/zcool-qingke-huangyou/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "zcool-qingke-huangyou";
> +  version = "1.000";
> +
> +  src = fetchFromGitHub {
> +    owner = "googlefonts";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "zcool-qingke-huangyou";
```
Repo name doesn't always match the program name (example: https://github.com/orgs/catppuccin/repositories), don't rely on pname
