From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: init at 0.6.2
Date: Tue, 29 Oct 2024 07:52:16 +0000
Message-ID: <345444.rc1820290250@nixpkgs.nixlore.dev>
In-Reply-To: <345444.patch.975f4c45ae5c@nixpkgs.nixlore.dev>
References: <345444@nixpkgs.nixlore.dev> <345444.patch.975f4c45ae5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345444#discussion_r1820290250
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/henrygd/beszel";
> +    changelog = "https://github.com/henrygd/beszel/releases/tag/v${version}";
> +    description = "Lightweight server monitoring hub with historical data, docker stats, and alerts";
> +    maintainers = with lib.maintainers; [ bot-wxt1221 ];
> +    license = lib.licenses.mit;

missing `mainProgram`?
