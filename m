From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] package overrides using a mini module system
Date: Fri, 06 Sep 2024 22:03:03 +0000
Message-ID: <312432.rc1747761600@nixpkgs.nixlore.dev>
In-Reply-To: <312432.patch.2ba00979cc5b@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev> <312432.patch.2ba00979cc5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432#discussion_r1747761600
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/options.nix b/pkgs/development/libraries/ffmpeg/options.nix
> @@ -0,0 +1,753 @@
> [...]
> +
> +      gate = lib.mkOption {
> +        default = true;
> +        description = ''
> +          Gates the default value for {option}`enable` behind a boolean. Use
> +          this to disable certain features on certain platforms by default.
> +        '';
> +      };

Perhaps this should be readOnly too.
