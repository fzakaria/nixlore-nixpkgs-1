From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: init at 0.3.3
Date: Fri, 29 Dec 2023 11:50:15 +0000
Message-ID: <277459.rc1438169643@nixpkgs.nixlore.dev>
In-Reply-To: <277459.r1798854184@nixpkgs.nixlore.dev>
References: <277459@nixpkgs.nixlore.dev> <277459.r1798854184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277459#discussion_r1438169643
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/treedome/default.nix b/pkgs/applications/misc/treedome/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +  postInstall = ''
> +    wrapProgram "$out/bin/treedome" \
> +      --set WEBKIT_DISABLE_COMPOSITING_MODE 1
> +  '';
> +
> +  meta = with lib; {
> +    description = "A local-first, encrypted, note taking application with tree-like structures, all written and saved in markdown";
> +    homepage = "https://gitlab.com/treedome/treedome";

> No updates, we migrate to here now -> https://codeberg.org/solver-orgz/treedome
