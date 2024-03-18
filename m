From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rockcraft: init at 1.2.2
Date: Mon, 18 Mar 2024 09:19:41 +0000
Message-ID: <295646.rc1528156583@nixpkgs.nixlore.dev>
In-Reply-To: <295646.patch.609376b08479@nixpkgs.nixlore.dev>
References: <295646@nixpkgs.nixlore.dev> <295646.patch.609376b08479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295646#discussion_r1528156583
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rockcraft/package.nix b/pkgs/by-name/ro/rockcraft/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    mainProgram = "rockcraft";
> +    description = "Create OCI images using the language from Snapcraft and Charmcraft";
> +    homepage = "https://github.com/canonical/rockcraft";
> +    changelog = "https://github.com/canonical/rockcraft/releases/tag/${version}";
> +    license = lib.licenses.lgpl3;

These should be the more specific `lgpl3Plus` or `lgpl3Only`
