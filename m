From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazysql: init at 0.1.8
Date: Sun, 16 Jun 2024 12:24:58 +0000
Message-ID: <303238.rc1641832053@nixpkgs.nixlore.dev>
In-Reply-To: <303238.rc1641511890@nixpkgs.nixlore.dev>
References: <303238@nixpkgs.nixlore.dev> <303238.rc1641511890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303238#discussion_r1641832053
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazysql/package.nix b/pkgs/by-name/la/lazysql/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-yPf9/SM4uET/I8FsDU1le9JgxELu0DR9k7mv8PnBwvQ=";
> +  };
> +
> +  vendorHash = "sha256-tgD6qoCVC1ox15VPJWVvhe4yg3R81ktMuW2dsaU69rY=";
> +
> +  buildInputs = [
> +    xorg.libX11

Cool. Just FYI, [the aarch64-darwin ofborg builders are having a hard time keeping up](https://ofborg.org/prometheus/graph?g0.expr=ofborg_queue_builder_waiting%7Barch!%3D%22aarch64-darwin-lowprior%22%2Carch!%3D%22x86_64-darwin-lowprior%22%7D%20or%20ofborg_queue_evaluator_waiting&g0.tab=0&g0.stacked=0&g0.show_exemplars=0&g0.range_input=3d), so it might take some time for it to get built. But everything else looks fine, so feel free to ping me for merge when ofborg is done if I don't see it by then.
