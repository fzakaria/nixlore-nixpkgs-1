From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] mmdebstrap: init at 1.4.0
Date: Sun, 26 Nov 2023 12:00:37 +0000
Message-ID: <270095.rc1405385652@nixpkgs.nixlore.dev>
In-Reply-To: <270095.patch.1523a9e52245@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev> <270095.patch.1523a9e52245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095#discussion_r1405385652
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mm/mmdebstrap/package.nix b/pkgs/by-name/mm/mmdebstrap/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    changelog = "https://gitlab.mister-muffin.de/josch/mmdebstrap/src/tag/${finalAttrs.version}/CHANGELOG.md";
> +    description = "An alternative to debootstrap which uses apt internally";
> +    homepage = "https://gitlab.mister-muffin.de/josch/mmdebstrap";
> +    # The source repo does not contain a LICENSE file.

License is inside the script files. Some is even public domain (proxysolver).
