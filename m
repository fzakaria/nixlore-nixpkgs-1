From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rime-wanxiang: add data updater
Date: Fri, 20 Jun 2025 04:16:37 +0000
Message-ID: <418310.rc2158006271@nixpkgs.nixlore.dev>
In-Reply-To: <418310@nixpkgs.nixlore.dev>
References: <418310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418310#discussion_r2158006271
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16832,4 +16832,6 @@ with pkgs;
>    davis = callPackage ../by-name/da/davis/package.nix {
>      php = php83; # https://github.com/tchapi/davis/issues/195
>    };
> +
> +  rime-wanxiang-pro = callPackage ../by-name/ri/rime-wanxiang/package-pro.nix { };

I don't know much about the pro edition, but it seems that your recipe for it is very similar to that of the standard edition. I think you'd better merge them into one file, and control the target via a parameter (like `isPro`).
