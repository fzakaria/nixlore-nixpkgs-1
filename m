From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] catspeak: init at 0.4.0
Date: Fri, 23 May 2025 02:40:09 +0000
Message-ID: <404932.rc2103689100@nixpkgs.nixlore.dev>
In-Reply-To: <404932.patch.c98a2e11a96f@nixpkgs.nixlore.dev>
References: <404932@nixpkgs.nixlore.dev> <404932.patch.c98a2e11a96f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404932#discussion_r2103689100
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catspeak/package.nix b/pkgs/by-name/ca/catspeak/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  cargoHash = "sha256-8PATds7OaD7/8FQ6XDKrCMdTcpZwi453UYq9dX/sSBk=";
> +
> +  meta = {
> +    description = "A cowsay like program of a speaking cat, written in rust.";
> +    homepage = "https://github.com/SchweGELBin/catspeak";
> +    changelog = "https://github.com/SchweGELBin/catspeak/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ SchweGELBin ];

missing `mainProgram`
