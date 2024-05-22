From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oink: init at 1.1.1
Date: Wed, 22 May 2024 21:20:39 +0000
Message-ID: <313466.rc1610664502@nixpkgs.nixlore.dev>
In-Reply-To: <313466.rc1610232193@nixpkgs.nixlore.dev>
References: <313466@nixpkgs.nixlore.dev> <313466.rc1610232193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313466#discussion_r1610664502
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/oink.nix b/nixos/modules/services/networking/oink.nix
> @@ -0,0 +1,84 @@
> [...]
> +    global = cfg.settings;
> +    domains = cfg.domains;
> +  };
> +in
> +{
> +  options.services.oink = {
> +    enable = mkEnableOption "Oink, a dynamic DNS client for Porkbun";
> +    settings = {

Applied, thanks.
