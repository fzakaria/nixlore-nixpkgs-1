From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] door-knocker: init at 0.4.1
Date: Sat, 23 Dec 2023 12:33:19 +0000
Message-ID: <268155.rc1435590321@nixpkgs.nixlore.dev>
In-Reply-To: <268155.patch.8547ba30a26c@nixpkgs.nixlore.dev>
References: <268155@nixpkgs.nixlore.dev> <268155.patch.8547ba30a26c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268155#discussion_r1435590321
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/door-knocker/package.nix b/pkgs/by-name/do/door-knocker/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  buildInputs = [
> +    glib
> +    gtk4
> +    libadwaita
> +  ];
> +
> +  meta = with lib; {
> +    description = "Tool to check the availability of portals";

Will want `mainProgram`.
