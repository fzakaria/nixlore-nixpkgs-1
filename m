From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Wed, 07 May 2025 07:27:41 +0000
Message-ID: <403862.rc2076982026@nixpkgs.nixlore.dev>
In-Reply-To: <403862.patch.2c503c36992b@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev> <403862.patch.2c503c36992b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#discussion_r2076982026
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sobjectizer/package.nix b/pkgs/by-name/so/sobjectizer/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    tag = "v.${finalAttrs.version}";
> +    hash = "sha256-tIqWgd6TppHfqZk3XHzhG0t+Nn8BQCTP81UD7ls67UE=";
> +  };
> +
> +  patches = [
> +    # Tests do not require the static library.
> +    (fetchpatch {
> +      url = "https://github.com/Stiffstream/sobjectizer/commit/10eb34c65ccdaa4fea62d0c4354b83104256370d.patch";

~~You should use `url` https://github.com/Stiffstream/sobjectizer/commit/8903cb6ab0547e8914506105dd97e6564aea9fc1.patch, as the commit you're pointing to can disappear, should the history be rewritten, whereas the one I recommended is attached to the PR, and cannot disappear~~
Your patch URL is fine 😄 ignore this message
