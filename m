From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poptracker: init at 0.25.7
Date: Tue, 16 Jan 2024 05:25:40 +0000
Message-ID: <280039.rc1452941103@nixpkgs.nixlore.dev>
In-Reply-To: <280039.patch.33182b1d7316@nixpkgs.nixlore.dev>
References: <280039@nixpkgs.nixlore.dev> <280039.patch.33182b1d7316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280039#discussion_r1452941103
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: rec {
> +  pname = "poptracker";
> +  version = "0.25.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "black-sliver";
> +    repo = "PopTracker";
> +    rev = "v${version}";

```suggestion
    rev = "v${finalAttrs.version}";
```
