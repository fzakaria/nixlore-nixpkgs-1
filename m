From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Mon, 05 May 2025 16:43:55 +0000
Message-ID: <403862.rc2073796348@nixpkgs.nixlore.dev>
In-Reply-To: <403862.rc2073402988@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev> <403862.rc2073402988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#discussion_r2073796348
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sobjectizer/package.nix b/pkgs/by-name/so/sobjectizer/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "Stiffstream";
> +    repo = "sobjectizer";
> +    tag = "v.${finalAttrs.version}";
> +    hash = "sha256-tIqWgd6TppHfqZk3XHzhG0t+Nn8BQCTP81UD7ls67UE=";
> +  };
> +

Good news 😄 the PR was merged, which means the linked patch should be referenced for this PR, and when the package updates, it can removed.
