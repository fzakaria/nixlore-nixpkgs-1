From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragenix: init at 0-unstable-2024-09-19
Date: Tue, 18 Feb 2025 12:19:16 +0000
Message-ID: <383042.rc1959641180@nixpkgs.nixlore.dev>
In-Reply-To: <383042.patch.c82c400647f7@nixpkgs.nixlore.dev>
References: <383042@nixpkgs.nixlore.dev> <383042.patch.c82c400647f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383042#discussion_r1959641180
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ragenix/package.nix b/pkgs/by-name/ra/ragenix/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    homepage = "https://github.com/yaxitech/ragenix";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [
> +      aciceri
> +    ];
> +    platforms = platforms.linux ++ platforms.darwin;
> +    mainProgram = "ragenix";
> +  };

```suggestion
  meta = {
    description = "Age-encrypted secrets for NixOS, drop-in replacement for agenix";
    homepage = "https://github.com/yaxitech/ragenix";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [
      aciceri
    ];
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
    mainProgram = "ragenix";
  };
```
