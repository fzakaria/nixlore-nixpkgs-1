From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flashlabel-yxwl: init at 1.2.1
Date: Wed, 30 Apr 2025 16:00:08 +0000
Message-ID: <350375.rc2068988382@nixpkgs.nixlore.dev>
In-Reply-To: <350375.rc2068942621@nixpkgs.nixlore.dev>
References: <350375@nixpkgs.nixlore.dev> <350375.rc2068942621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350375#discussion_r2068988382
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashlabel-yxwl/package.nix b/pkgs/by-name/fl/flashlabel-yxwl/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +        - D80
> +        - D80 Pro
> +        - Y8
> +        - Y8 Pro
> +        - Y80
> +    '';
> +    homepage = "https://flashlabel.com/";
> +    downloadPage = "https://help.flashlabel.com/support/solutions/articles/150000191214";

you can mark all the comments that you addressed as resolved. makes it easier to see what's left to do. (I, the reviewer don't have the option to mark even the comments I left as resolved. see orgs/community discussion 8327)
