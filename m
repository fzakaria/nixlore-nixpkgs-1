From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wordfence-cli: init at 5.0.1
Date: Mon, 02 Jun 2025 18:55:28 +0000
Message-ID: <409458.rc2121931218@nixpkgs.nixlore.dev>
In-Reply-To: <409458.rc2103116805@nixpkgs.nixlore.dev>
References: <409458@nixpkgs.nixlore.dev> <409458.rc2103116805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409458#discussion_r2121931218
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordfence-cli/package.nix b/pkgs/by-name/wo/wordfence-cli/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +      changelog = "https://github.com/wordfence/wordfence-cli/releases";
> +      license = licenses.gpl3;
> +      maintainers = with maintainers; [
> +        am-on
> +      ];
> +      platforms = [
> +        "x86_64-linux"
> +      ];

I filed https://github.com/wordfence/wordfence-cli/issues/324 to see if they can adopt the `vectorscan` fork of hyperscan. That would support far more platforms.
