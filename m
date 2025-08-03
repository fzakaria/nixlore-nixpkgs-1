From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/auditd: support plugins
Date: Sun, 03 Aug 2025 20:22:42 +0000
Message-ID: <420043.rc2250123294@nixpkgs.nixlore.dev>
In-Reply-To: <420043.rc2250082025@nixpkgs.nixlore.dev>
References: <420043@nixpkgs.nixlore.dev> <420043.rc2250082025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420043#discussion_r2250123294
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -4,16 +4,260 @@
> [...]
> +    );
> +in
>  {
> -  options.security.auditd.enable = lib.mkEnableOption "the Linux Audit daemon";
> +  options.security.auditd = {
> +    enable = lib.mkEnableOption "the Linux Audit daemon";
> +
> +    config = lib.mkOption {

renamed plugin config to settings too for consistency.
