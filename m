From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-fast-build: init at 1.0.0
Date: Mon, 01 Jul 2024 20:05:27 +0000
Message-ID: <313554.rc1661489034@nixpkgs.nixlore.dev>
In-Reply-To: <313554.patch.71f2e6b8b030@nixpkgs.nixlore.dev>
References: <313554@nixpkgs.nixlore.dev> <313554.patch.71f2e6b8b030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313554#discussion_r1661489034
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-fast-build/package.nix b/pkgs/by-name/ni/nix-fast-build/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    passthru.updateScript = nix-update-script { };
> +  };
> +
> +  meta = with lib; {
> +    description = "Combine the power of nix-eval-jobs with nix-output-monitor to speed-up your evaluation and building process";
> +    homepage = "https://github.com/Mic92/nix-fast-build";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ getchoo ];

```suggestion
    maintainers = with maintainers; [ getchoo mic92 ];
```
