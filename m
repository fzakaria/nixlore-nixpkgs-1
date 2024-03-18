From: "rsniezek" <rsniezek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: init at 1.0.1
Date: Mon, 18 Mar 2024 09:34:23 +0000
Message-ID: <296127.rc1528184212@nixpkgs.nixlore.dev>
In-Reply-To: <296127.rc1526544154@nixpkgs.nixlore.dev>
References: <296127@nixpkgs.nixlore.dev> <296127.rc1526544154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296127#discussion_r1528184212
X-GitHub-Login: rsniezek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +      --suffix PATH : ${lib.makeBinPath [ xdg-utils coreutils ]}
> +    )
> +  '';
> +
> +  meta = with lib; {
> +    description = "Desktop application for Proton Mail";
> +    homepage = "https://www.proton.me/mail";
> +    license = licenses.free;

changed to gpl3Plus as this seems to be most accurate. @SebTM in case you get any conflicting info from the team, feel free to update.
