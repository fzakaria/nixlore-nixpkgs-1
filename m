From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wordfence-cli: init at 5.0.1
Date: Mon, 02 Jun 2025 18:31:04 +0000
Message-ID: <409458.rc2121883511@nixpkgs.nixlore.dev>
In-Reply-To: <409458.patch.d69e4c1df409@nixpkgs.nixlore.dev>
References: <409458@nixpkgs.nixlore.dev> <409458.patch.d69e4c1df409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409458#discussion_r2121883511
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordfence-cli/package.nix b/pkgs/by-name/wo/wordfence-cli/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +      description = "Wordfence malware and vulnerability scanner command line utility";
> +      homepage = "https://github.com/wordfence/wordfence-cli";
> +      changelog = "https://github.com/wordfence/wordfence-cli/releases";
> +      license = lib.licenses.gpl3;
> +      maintainers = [ lib.maintainers.am-on ];
> +      platforms = [
> +        "x86_64-linux"
> +      ];

You can remove this. This will be limited automagically to what `pcre` and ~~`hyperscan`~~ `vectorscan` can support.
