From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Thu, 24 Apr 2025 04:25:38 +0000
Message-ID: <361571.rc2057506974@nixpkgs.nixlore.dev>
In-Reply-To: <361571.rc2053023897@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.rc2053023897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2057506974
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.md b/nixos/modules/services/networking/pihole-ftl.md
> @@ -0,0 +1,124 @@
> [...]
> +```nix
> +{
> +  services.pihole-ftl = {
> +    enable = true;
> +    queryLogDeleter.enable = true;
> +    lists = [
> +      {
> +        url = "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts";

If it's not so difficult to do, it would be good to at least have the option for a static configuration.

Don't block merging this for doing this though. It can be added in a follow-up pr.
