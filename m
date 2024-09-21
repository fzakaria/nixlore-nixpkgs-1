From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autologin: init at 1.0.0
Date: Sat, 21 Sep 2024 01:30:26 +0000
Message-ID: <340557.rc1769387339@nixpkgs.nixlore.dev>
In-Reply-To: <340557.patch.d8eefe565547@nixpkgs.nixlore.dev>
References: <340557@nixpkgs.nixlore.dev> <340557.patch.d8eefe565547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340557#discussion_r1769387339
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autologin/package.nix b/pkgs/by-name/au/autologin/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "autologin";
> +  version = "1.0.0";
> +
> +  src = fetchFromSourcehut {
> +    owner = "~kennylevinsen";
> +    repo = pname;

```suggestion
    repo = "autologin";
```
