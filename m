From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/selinux: init
Date: Thu, 10 Apr 2025 13:52:17 +0000
Message-ID: <396177.rc2037476630@nixpkgs.nixlore.dev>
In-Reply-To: <396177.rc2030513160@nixpkgs.nixlore.dev>
References: <396177@nixpkgs.nixlore.dev> <396177.rc2030513160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396177#discussion_r2037476630
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/selinux.nix b/nixos/modules/security/selinux.nix
> @@ -0,0 +1,106 @@
> [...]
> +{
> +  meta.maintainers = with lib.maintainers; [
> +    RossComputerGuy
> +  ];
> +
> +  options.security.selinux = {
> +    enable = lib.mkEnableOption "SELinux";
> +    policy = lib.mkOption {

That's not how it works, it doesn't take paths.
