From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jxscout: init at 0.8.2
Date: Mon, 19 May 2025 23:35:43 +0000
Message-ID: <403921.rc2096610134@nixpkgs.nixlore.dev>
In-Reply-To: <403921.rc2072478904@nixpkgs.nixlore.dev>
References: <403921@nixpkgs.nixlore.dev> <403921.rc2072478904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403921#discussion_r2096610134
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jx/jxscout/package.nix b/pkgs/by-name/jx/jxscout/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  vendorHash = null;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +

At first glance, `gitUpdater` would be the better choice.
