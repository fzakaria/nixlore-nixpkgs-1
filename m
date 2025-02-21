From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] layan-cursors: init at 2021-08-01
Date: Fri, 21 Feb 2025 23:39:27 +0000
Message-ID: <383559.rc1966324513@nixpkgs.nixlore.dev>
In-Reply-To: <383559.patch.719b4583863e@nixpkgs.nixlore.dev>
References: <383559@nixpkgs.nixlore.dev> <383559.patch.719b4583863e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383559#discussion_r1966324513
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/layan-cursors/package.nix b/pkgs/by-name/la/layan-cursors/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "cursor theme inspired by layan gtk theme and based on capitaine-cursors";

Please change the description to fit https://nixos.org/manual/nixpkgs/stable/#var-meta-description
