From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-top: init 0.3.0
Date: Sat, 06 Jul 2024 22:15:05 +0000
Message-ID: <325117.rc1667466783@nixpkgs.nixlore.dev>
In-Reply-To: <325117.rc1667440794@nixpkgs.nixlore.dev>
References: <325117@nixpkgs.nixlore.dev> <325117.rc1667440794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325117#discussion_r1667466783
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-top/default.nix b/pkgs/tools/package-management/nix-top/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    ruby
> +  ];
> +
> +  installPhase = ''

I don't understand what you're getting at here, can you give more details?
