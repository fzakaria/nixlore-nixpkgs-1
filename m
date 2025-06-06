From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Fri, 06 Jun 2025 01:04:09 +0000
Message-ID: <406725.rc2131202316@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2125316082@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2125316082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2131202316
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.md b/nixos/modules/services/networking/nordvpn.md
> @@ -0,0 +1,56 @@
> [...]
> +{
> +  services.nordvpn.enable = true;
> +  networking.firewall.enable = false;
> +}
> +```
> +
> +Currently, the NixOS firewall must be disabled to connect to the NordVPN service,
> +as its rules conflict with NordVPN’s firewall requirements.

I think I've seen and encountered that before when using just wire guard:

https://discourse.nixos.org/t/solved-wireguard-and-firewall-weirdness/58126/4

My understanding is that NordVPN also makes use of wire guard as well, no?
