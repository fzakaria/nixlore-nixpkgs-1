From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/privatebin: init module & privatebin: init at 1.7.4
Date: Thu, 26 Sep 2024 15:27:33 +0000
Message-ID: <344014.rc1777317481@nixpkgs.nixlore.dev>
In-Reply-To: <344014.rc1772915949@nixpkgs.nixlore.dev>
References: <344014@nixpkgs.nixlore.dev> <344014.rc1772915949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344014#discussion_r1777317481
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/privatebin/package.nix b/pkgs/by-name/pr/privatebin/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +      mkdir -p $out
> +      cp -R $src/* $out
> +      runHook postInstall
> +    '';
> +
> +    meta = {
> +      changelog = "https://github.com/PrivateBin/PrivateBin/releases/tag/${version}";
> +      description = "Privatebin: A minimalist, open source online pastebin where the server has zero knowledge of pasted data.";

Made the change!
