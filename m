From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albyhub: init at 1.17.1
Date: Wed, 12 Mar 2025 15:50:40 +0000
Message-ID: <368929.rc1991801740@nixpkgs.nixlore.dev>
In-Reply-To: <368929@nixpkgs.nixlore.dev>
References: <368929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929#discussion_r1991801740
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/albyhub/glalby-go/default.nix b/pkgs/by-name/al/albyhub/glalby-go/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  vendorHash = null;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  installPhase = ''

Same as above
