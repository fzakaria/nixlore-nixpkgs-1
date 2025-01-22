From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-manager: init at 1.5.2
Date: Wed, 22 Jan 2025 08:31:25 +0000
Message-ID: <372403.rc1924899246@nixpkgs.nixlore.dev>
In-Reply-To: <372403.patch.b712cb147338@nixpkgs.nixlore.dev>
References: <372403@nixpkgs.nixlore.dev> <372403.patch.b712cb147338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372403#discussion_r1924899246
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bs-manager/package.nix b/pkgs/by-name/bs/bs-manager/package.nix
> @@ -0,0 +1,172 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    changelog = "https://github.com/Zagrios/bs-manager/blob/master/CHANGELOG.md";
> +    description = "BSManager: Your Beat Saber Assistant";
> +    homepage = "https://github.com/Zagrios/bs-manager";
> +    license = lib.licenses.gpl3Only;

Upstream has an interesting approach to licensing. There is a random "Update license" commit that goes from GPL 2 to GPL 3, and package.json states MIT https://github.com/Zagrios/bs-manager/blob/5f6cf77f53325f16e7c6eb82c47e796ee3a2a8e7/package.json#L58

gpl3Only is probably the intended license here.
