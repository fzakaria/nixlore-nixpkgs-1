From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Sun, 16 Jun 2024 12:01:08 +0000
Message-ID: <316975.rc1641811087@nixpkgs.nixlore.dev>
In-Reply-To: <316975.rc1641570938@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev> <316975.rc1641570938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#discussion_r1641811087
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -0,0 +1,130 @@
> [...]
> +          '';
> +          default = {
> +            scale = 0.8;
> +            bitrate = 50000000;
> +            encoders = [
> +              {
> +                encoder = "nvenc";
> +                codec = "h265";

It's what's set to default upstream so that's what I put here, but we can always change it. By default the config option is not even enabled.
