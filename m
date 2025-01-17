From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/automx2: multi-domain support, service improvements, configurability
Date: Fri, 17 Jan 2025 13:58:35 +0000
Message-ID: <370074.rc1920231803@nixpkgs.nixlore.dev>
In-Reply-To: <370074.patch.89aa3123ed96@nixpkgs.nixlore.dev>
References: <370074@nixpkgs.nixlore.dev> <370074.patch.89aa3123ed96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370074#discussion_r1920231803
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/automx2.nix b/nixos/modules/services/mail/automx2.nix
> @@ -8,6 +8,64 @@
>  let
>    cfg = config.services.automx2;
>    format = pkgs.formats.json { };
> +  imapSmtpServerType = lib.types.mkOptionType {

automx2 also support 'pop' as server type.
