From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verdict: init at 1.4.2
Date: Sat, 30 Dec 2023 22:38:38 +0000
Message-ID: <277172.rc1438736725@nixpkgs.nixlore.dev>
In-Reply-To: <277172.patch.2c47278caba5@nixpkgs.nixlore.dev>
References: <277172@nixpkgs.nixlore.dev> <277172.patch.2c47278caba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277172#discussion_r1438736725
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verdict/package.nix b/pkgs/by-name/ve/verdict/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "verdict";
> +  version = "1.4.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "sandialabs";
> +    repo = "verdict";
> +    rev = "refs/tags/${finalAttrs.version}";

```suggestion
    rev = finalAttrs.version;
```
