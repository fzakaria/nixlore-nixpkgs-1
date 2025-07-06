From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustical: init at 0.4.11
Date: Sun, 06 Jul 2025 19:38:02 +0000
Message-ID: <422997.rc2188531153@nixpkgs.nixlore.dev>
In-Reply-To: <422997.patch.5320b897a0c8@nixpkgs.nixlore.dev>
References: <422997@nixpkgs.nixlore.dev> <422997.patch.5320b897a0c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422997#discussion_r2188531153
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustical/package.nix b/pkgs/by-name/ru/rustical/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "rustical";
> +  version = "0.4.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "lennart-k";
> +    repo = "rustical";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
