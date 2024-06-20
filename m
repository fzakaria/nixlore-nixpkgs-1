From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Thu, 20 Jun 2024 16:03:02 +0000
Message-ID: <316975.rc1647814371@nixpkgs.nixlore.dev>
In-Reply-To: <316975.rc1646700755@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev> <316975.rc1646700755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#discussion_r1647814371
X-GitHub-Login: Pandapip1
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
> +                encoder = "x264";
> +                codec = "h265";

+0 to no config file by default. Alternatively, you could add a systemd unit that checks the hardware and generates a config file at runtime.
