From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fishPlugins: init multiple fish shell plugins
Date: Tue, 03 Dec 2024 07:35:37 +0000
Message-ID: <361183.rc1867185977@nixpkgs.nixlore.dev>
In-Reply-To: <361183.patch.a8a16d2bed54@nixpkgs.nixlore.dev>
References: <361183@nixpkgs.nixlore.dev> <361183.patch.a8a16d2bed54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361183#discussion_r1867185977
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/nvm.nix b/pkgs/shells/fish/plugins/nvm.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "jorgebucaran";
> +    repo = "nvm.fish";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-B7Ze0a5Zp+5JVsQUOv97mKHh5wiv3ejsDhJMrK7YOx4=";
> +  };
> +
> +  meta = {
> +    description = "Node.js version manager you'll adore, crafted just for Fish";

In Nixpkgs we like to be boring and impersonal
```suggestion
    description = "Node.js version manager crafted just for Fish";
```
