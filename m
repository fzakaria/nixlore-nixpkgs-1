From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Wed, 11 Sep 2024 16:53:44 +0000
Message-ID: <337953.rc1755168635@nixpkgs.nixlore.dev>
In-Reply-To: <337953.r2297922685@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev> <337953.r2297922685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#discussion_r1755168635
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrixzulipbridge/package.nix b/pkgs/by-name/ma/matrixzulipbridge/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    hash = "sha256-5bDqZb8xx5SjThZUSmOcctwo6B15cjkIwA26QNfED2A=";
> +  };
> +
> +  build-system = with python3Packages; [
> +    poetry-core
> +  ];
> +
> +  dependencies = with python3Packages; [

```suggestion
  dependencies = [
```
