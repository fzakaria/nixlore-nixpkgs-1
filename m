From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.miraie-ac: init at 1.1.1
Date: Tue, 19 Aug 2025 02:17:09 +0000
Message-ID: <422479.rc2283891026@nixpkgs.nixlore.dev>
In-Reply-To: <422479.patch.8a16a2522b4c@nixpkgs.nixlore.dev>
References: <422479@nixpkgs.nixlore.dev> <422479.patch.8a16a2522b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422479#discussion_r2283891026
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/miraie/package.nix b/pkgs/servers/home-assistant/custom-components/miraie/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    changelog = "https://github.com/rkzofficial/ha-miraie-ac/releases/tag/v${version}";
> +    description = "Home Assistant component for Miraie ACs";
> +    homepage = "https://github.com/rkzofficial/ha-miraie-ac";
> +    maintainers = with lib.maintainers; [ ananthb ];
> +    license = lib.licenses.mit;

https://github.com/rkzofficial/ha-miraie-ac/blob/main/LICENSE
