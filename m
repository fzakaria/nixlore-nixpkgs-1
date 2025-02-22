From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] layan-cursors: init at 2021-08-01
Date: Sat, 22 Feb 2025 16:39:36 +0000
Message-ID: <383559.rc1966553214@nixpkgs.nixlore.dev>
In-Reply-To: <383559.rc1966552431@nixpkgs.nixlore.dev>
References: <383559@nixpkgs.nixlore.dev> <383559.rc1966552431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383559#discussion_r1966553214
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/layan-cursors/package.nix b/pkgs/by-name/la/layan-cursors/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Cursor theme inspired by layan gtk theme and based on capitaine-cursors";
> +    downloadPage = "https://github.com/vinceliuice/Layan-cursors/releases";

Thanks for that, Done!
