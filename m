From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktls-utils: init at 0.10
Date: Mon, 18 Dec 2023 15:07:54 +0000
Message-ID: <275099.rc1430279760@nixpkgs.nixlore.dev>
In-Reply-To: <275099.patch.aaae1b52a3c2@nixpkgs.nixlore.dev>
References: <275099@nixpkgs.nixlore.dev> <275099.patch.aaae1b52a3c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275099#discussion_r1430279760
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kt/ktls-utils/package.nix b/pkgs/by-name/kt/ktls-utils/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    repo = "ktls-utils";
> +    rev = "ktls-utils-${version}";
> +    hash = "sha256-1HceFajSSq1D3IMeGQF+i/iW1lL2opLLWFfsRHW9atg=";
> +  };
> +
> +  nativeBuildInputs = [
> +    automake
> +    autoconf

```suggestion
    autoreconfHook
```
