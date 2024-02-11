From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinymembench: init at 0.4
Date: Sun, 11 Feb 2024 16:32:15 +0000
Message-ID: <287542.rc1485625295@nixpkgs.nixlore.dev>
In-Reply-To: <287542.patch.d6ea56801391@nixpkgs.nixlore.dev>
References: <287542@nixpkgs.nixlore.dev> <287542.patch.d6ea56801391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287542#discussion_r1485625295
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinymembench/package.nix b/pkgs/by-name/ti/tinymembench/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ssvb/tinymembench";
> +    description = "Simple benchmark for memory throughput and latency";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ lorenz ];

```suggestion
    mainProgram = "tinymembench";
    maintainers = with maintainers; [ lorenz ];
```
https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
