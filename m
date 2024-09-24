From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/privatebin: init module & privatebin: init at 1.7.4
Date: Tue, 24 Sep 2024 08:40:10 +0000
Message-ID: <344014.rc1772916174@nixpkgs.nixlore.dev>
In-Reply-To: <344014.patch.2a06cac30ae8@nixpkgs.nixlore.dev>
References: <344014@nixpkgs.nixlore.dev> <344014.patch.2a06cac30ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344014#discussion_r1772916174
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/privatebin/package.nix b/pkgs/by-name/pr/privatebin/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    '';
> +
> +    meta = {
> +      changelog = "https://github.com/PrivateBin/PrivateBin/releases/tag/${version}";
> +      description = "Privatebin: A minimalist, open source online pastebin where the server has zero knowledge of pasted data.";
> +      homepage = "https://privatebin.info";
> +      license = lib.licenses.gpl2;
> +      maintainers = [ lib.maintainers.savyajha ];

missing `mainProgram`
