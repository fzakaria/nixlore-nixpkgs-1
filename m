From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Thu, 08 May 2025 22:28:23 +0000
Message-ID: <361571.rc2080545683@nixpkgs.nixlore.dev>
In-Reply-To: <361571.rc2074703699@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.rc2074703699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2080545683
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pihole-web.md b/nixos/modules/services/web-apps/pihole-web.md
> @@ -0,0 +1,19 @@
> [...]
> +
> +Example configuration:
> +
> +```nix
> +{
> +  services.pihole-web = {
> +    enable = true;
> +    port = 80;

Fixed, thanks
