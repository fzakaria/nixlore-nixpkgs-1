From: "DrakeTDL" <DrakeTDL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: refactor; 0.25.1 -> 0.27.2; nixos/stash: init
Date: Sun, 08 Sep 2024 00:27:24 +0000
Message-ID: <323231.rc1749014793@nixpkgs.nixlore.dev>
In-Reply-To: <323231.rc1742687100@nixpkgs.nixlore.dev>
References: <323231@nixpkgs.nixlore.dev> <323231.rc1742687100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323231#discussion_r1749014793
X-GitHub-Login: DrakeTDL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -0,0 +1,504 @@
> [...]
> +      path = [
> +        ffmpeg-full
> +        python3
> +        ruby
> +      ];
> +      environment.STASH_CONFIG_FILE = "${cfg.dataDir}/config.yml";
> +      serviceConfig = {
> +        DynamicUser = true;

That's good to know for future reference. Done.
