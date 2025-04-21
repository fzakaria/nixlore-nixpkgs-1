From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Mon, 21 Apr 2025 21:51:27 +0000
Message-ID: <361571.rc2053037313@nixpkgs.nixlore.dev>
In-Reply-To: <361571.rc2053023897@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.rc2053023897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2053037313
X-GitHub-Login: averyvigolo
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

Just noticed you suggested putting it in a comment. I'm not really against it, but I would prefer to add a warning that it won't be automatically updated
