From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] choose-gui: init 1.3.1
Date: Thu, 04 Jul 2024 21:02:47 +0000
Message-ID: <288931.rc1666062087@nixpkgs.nixlore.dev>
In-Reply-To: <288931.rc1661560926@nixpkgs.nixlore.dev>
References: <288931@nixpkgs.nixlore.dev> <288931.rc1661560926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288931#discussion_r1666062087
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/choose-gui/package.nix b/pkgs/by-name/ch/choose-gui/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    rev = version;
> +    hash = "sha256-oR0GgMinKcBHaZWdE7O+mdbiLKKjkweECKbi80bjW+c=";
> +  };
> +
> +  buildInputs = [
> +    coreutils
> +    darwin.apple_sdk.frameworks.Cocoa
> +    xcbuild

(I haven't been able to find super clear definitions differentiating between `buildInputs` and `nativeBuildInputs` -- would love any pointers to documentation that clearly describe them if possible so I can better understand)
