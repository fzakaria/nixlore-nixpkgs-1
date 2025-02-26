From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roomarranger: init at 10.0.1
Date: Wed, 26 Feb 2025 19:28:05 +0000
Message-ID: <384740.rc1972256186@nixpkgs.nixlore.dev>
In-Reply-To: <384740.patch.d6521f550362@nixpkgs.nixlore.dev>
References: <384740@nixpkgs.nixlore.dev> <384740.patch.d6521f550362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384740#discussion_r1972256186
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roomarranger/package.nix b/pkgs/by-name/ro/roomarranger/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    url = "https://f000.backblazeb2.com/file/rooarr/rooarr1001-linux64.tar.gz";
> +    hash = "sha256-OwJSOfyTQinVKzrJftpFa5NN1kGweBezedpL2aE4LbE=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    qt6.wrapQtAppsHook
> +    (lib.getLib stdenv.cc.cc)

```suggestion
```

Not needed.
