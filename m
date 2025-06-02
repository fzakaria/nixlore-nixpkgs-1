From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unibear: init at 0.4.2
Date: Mon, 02 Jun 2025 11:45:00 +0000
Message-ID: <413207.rc2120899838@nixpkgs.nixlore.dev>
In-Reply-To: <413207.rc2120892052@nixpkgs.nixlore.dev>
References: <413207@nixpkgs.nixlore.dev> <413207.rc2120892052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413207#discussion_r2120899838
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unibear/package.nix b/pkgs/by-name/un/unibear/package.nix
> @@ -0,0 +1,54 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +  nix-update-script,
> +}:
> +let
> +  os-arch =

True, you are right! I missed that, since I used the package.nix file for copilot-language-server as a template.
Is there a best practice for such situations? Something that would work with nix-update too?
