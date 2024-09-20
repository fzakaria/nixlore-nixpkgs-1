From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geekbench-ai: init at 1.1.0
Date: Fri, 20 Sep 2024 04:59:39 +0000
Message-ID: <343152.rc1767984227@nixpkgs.nixlore.dev>
In-Reply-To: <343152.patch.86025003dee7@nixpkgs.nixlore.dev>
References: <343152@nixpkgs.nixlore.dev> <343152.patch.86025003dee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343152#discussion_r1767984227
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geekbench-ai/package.nix b/pkgs/by-name/ge/geekbench-ai/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +      fi
> +    done
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A cross-platform AI benchmark that uses real-world machine learning tasks to evaluate AI workload performance";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
