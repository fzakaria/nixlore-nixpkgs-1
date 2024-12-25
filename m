From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Wed, 25 Dec 2024 19:18:01 +0000
Message-ID: <368048.rc1897455117@nixpkgs.nixlore.dev>
In-Reply-To: <368048.rc1897098020@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev> <368048.rc1897098020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#discussion_r1897455117
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +      hash = "sha256-0mCnKIR3GS1TL+g0h+y2cAlqbBogf88WxN8xJvmFl4g=";
> +    };
> +
> +    buildInputs = [
> +      nodejs
> +      python3
> +      fontconfig
> +      electron_29

Find a way to only build the bundle then makeWrapper the bundle using one of the packaged electron. If it works it works.
