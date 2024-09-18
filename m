From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitify: init at 5.16.1
Date: Wed, 18 Sep 2024 10:56:59 +0000
Message-ID: <338744.rc1764846308@nixpkgs.nixlore.dev>
In-Reply-To: <338744.patch.1e44a426213f@nixpkgs.nixlore.dev>
References: <338744@nixpkgs.nixlore.dev> <338744.patch.1e44a426213f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338744#discussion_r1764846308
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitify/package.nix b/pkgs/by-name/gi/gitify/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "gitify";
> +  version = "5.13.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "gitify-app";
> +    repo = "gitify";
> +    rev = "refs/tags/v${version}";

```suggestion
    rev = "refs/tags/v${finalAttrs.version}";
```
