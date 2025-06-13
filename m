From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] container: init at 0.1.0
Date: Fri, 13 Jun 2025 20:27:51 +0000
Message-ID: <415888.rc2146040325@nixpkgs.nixlore.dev>
In-Reply-To: <415888.rc2142123676@nixpkgs.nixlore.dev>
References: <415888@nixpkgs.nixlore.dev> <415888.rc2142123676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415888#discussion_r2146040325
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/container/package.nix b/pkgs/by-name/co/container/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    license = lib.licenses.asl20;
> +    mainProgram = "container";
> +    maintainers = with lib.maintainers; [
> +      xiaoxiangmoe
> +    ];
> +    platforms = [
> +      "aarch64-darwin"
> +    ];

Thanks for accepting the review suggestions and making the changes, @xiaoxiangmoe, much appreciated.

I'd like to better understand the motivation to init this package from binary and then build from source, mind providing more context on your thinking?

Currently I fail to see any benefit over building from source also in this PR.
