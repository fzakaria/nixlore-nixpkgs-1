From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackhole: init at 0.6.1
Date: Fri, 08 Aug 2025 22:56:40 +0000
Message-ID: <413992.rc2264102324@nixpkgs.nixlore.dev>
In-Reply-To: <413992.patch.36aac433f999@nixpkgs.nixlore.dev>
References: <413992@nixpkgs.nixlore.dev> <413992.patch.36aac433f999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413992#discussion_r2264102324
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackhole/package.nix b/pkgs/by-name/bl/blackhole/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "blackhole";
> +  version = "0.6.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "existentialaudio";
> +    repo = "BlackHole";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
use tag for a tag
