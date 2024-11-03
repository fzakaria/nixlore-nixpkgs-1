From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hybridbar: init at 0.4.9
Date: Sun, 03 Nov 2024 18:46:00 +0000
Message-ID: <353456.rc1827042811@nixpkgs.nixlore.dev>
In-Reply-To: <353456.r2411922175@nixpkgs.nixlore.dev>
References: <353456@nixpkgs.nixlore.dev> <353456.r2411922175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353456#discussion_r1827042811
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/HybridBar/package.nix b/pkgs/by-name/hy/HybridBar/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  version = "0.4.9";
> +
> +  src = fetchFromGitHub {
> +    url = "https://github.com/vars1ty/HybridBar/archive/refs/tags/0.4.9.tar.gz";
> +    owner = "vars1ty";
> +    repo = "HybridBar";
> +    rev = "v0.4.9";
> +    sha256 = "sha256-e9QVDDN8AtCZYuYqef1rzLJ0mklaKXzxgj+ZqGrSYEY=";

```suggestion
    hash = "sha256-e9QVDDN8AtCZYuYqef1rzLJ0mklaKXzxgj+ZqGrSYEY=";
```
