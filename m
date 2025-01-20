From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedistar: init at 1.11.0
Date: Mon, 20 Jan 2025 23:31:05 +0000
Message-ID: <366043.rc1922910116@nixpkgs.nixlore.dev>
In-Reply-To: <366043.patch.7d568727cf97@nixpkgs.nixlore.dev>
References: <366043@nixpkgs.nixlore.dev> <366043.patch.7d568727cf97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366043#discussion_r1922910116
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fedistar/package.nix b/pkgs/by-name/fe/fedistar/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  doCheck = false; # This version's tests do not pass
> +
> +  meta = {
> +    description = "Multi-column Fediverse client application for desktop";
> +    homepage = "https://fedistar.net/";
> +    mainProgram = "fedistar";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = [ lib.maintainers.noodlez1232 ];

Nit: easier to add new maintainers later
```suggestion
    maintainers = with lib.maintainers; [ 
      oodlez1232
    ];
```
