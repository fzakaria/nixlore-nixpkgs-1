From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] algia: init at 0.0.74
Date: Sun, 07 Jul 2024 14:00:26 +0000
Message-ID: <324971.rc1667700691@nixpkgs.nixlore.dev>
In-Reply-To: <324971.patch.cff7937495d8@nixpkgs.nixlore.dev>
References: <324971@nixpkgs.nixlore.dev> <324971.patch.cff7937495d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324971#discussion_r1667700691
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/algia/package.nix b/pkgs/by-name/al/algia/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "algia";
> +  version = "0.0.74";
> +
> +  src = fetchFromGitHub {
> +    owner = "mattn";
> +    repo = "algia";
> +    rev = "v${version}";
> +    sha256 = "sha256-t6XDw40FTa7QkZmOkgAufWV1aFjQrLWmycp+zcVYQWs=";

```suggestion
    hash = "sha256-t6XDw40FTa7QkZmOkgAufWV1aFjQrLWmycp+zcVYQWs=";
```
