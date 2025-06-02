From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albyhub: init at 1.17.1
Date: Mon, 02 Jun 2025 20:25:11 +0000
Message-ID: <368929.rc2122087176@nixpkgs.nixlore.dev>
In-Reply-To: <368929.patch.08d3f6944a3c@nixpkgs.nixlore.dev>
References: <368929@nixpkgs.nixlore.dev> <368929.patch.08d3f6944a3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929#discussion_r2122087176
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/albyhub/ldk-node-go/default.nix b/pkgs/by-name/al/albyhub/ldk-node-go/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  propagatedBuildInputs = [ ldkNode ];
> +
> +  meta = {
> +    description = "Experimental Go bindings for LDK-node";
> +    homepage = "https://github.com/getAlby/ldk-node-go";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.x86_64 ++ lib.platforms.aarch64;

remove this line, let's build for all go supported platforms
