From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnunet-messenger-cli: init at 0.3.1
Date: Sat, 31 May 2025 01:25:44 +0000
Message-ID: <403256.rc2116971823@nixpkgs.nixlore.dev>
In-Reply-To: <403256.patch.e89b17de0bcd@nixpkgs.nixlore.dev>
References: <403256@nixpkgs.nixlore.dev> <403256.patch.e89b17de0bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403256#discussion_r2116971823
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgnunetchat/package.nix b/pkgs/by-name/li/libgnunetchat/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  version = "0.5.3";
> +
> +  src = fetchgit {
> +    url = "https://git.gnunet.org/libgnunetchat.git";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-DhXPYa8ya9cEbwa4btQTrpjfoTGhzBInWXXH4gmDAQw=";
> +  };
> +

same as above
