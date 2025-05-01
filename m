From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnunet-messenger-cli: init at 0.3.1
Date: Thu, 01 May 2025 16:37:59 +0000
Message-ID: <403256.rc2070491223@nixpkgs.nixlore.dev>
In-Reply-To: <403256.patch.e89b17de0bcd@nixpkgs.nixlore.dev>
References: <403256@nixpkgs.nixlore.dev> <403256.patch.e89b17de0bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403256#discussion_r2070491223
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnunet-messenger-cli/package.nix b/pkgs/by-name/gn/gnunet-messenger-cli/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://git.gnunet.org/messenger-cli.git";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-8Iby3IZXEZJ1dqVV62xDzXx/qq7JKhVtn6ZLb697ZSw=";
> +  };
> +
> +  INSTALL_DIR = (placeholder "out") + "/";

```suggestion
  env.INSTALL_DIR = (placeholder "out") + "/";
```
