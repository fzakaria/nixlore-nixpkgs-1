From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbd: init at 1.50-unstable-2016-01-04
Date: Sat, 24 Feb 2024 11:45:15 +0000
Message-ID: <288104.rc1501415093@nixpkgs.nixlore.dev>
In-Reply-To: <288104.patch.001ed29519b1@nixpkgs.nixlore.dev>
References: <288104@nixpkgs.nixlore.dev> <288104.patch.001ed29519b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288104#discussion_r1501415093
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbd/package.nix b/pkgs/by-name/db/dbd/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "gitdurandal";
> +    repo = "dbd";
> +    rev = "8cf5350781b6753fcdd863148a5dcc6976e693ca";
> +    hash = "sha256-b2yBZ2/Ab+SviKNlyZgdfiZ7GGZ1sonZnblD0i+vuFw=";
> +  };
> +
> +  makeFlags = [
> +    "PREFIX=${placeholder "out"}/local"

```suggestion
    "PREFIX=${placeholder "out"}"
```
