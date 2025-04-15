From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jsql-injection: init at 0.112
Date: Tue, 15 Apr 2025 11:03:27 +0000
Message-ID: <398510.rc2044264996@nixpkgs.nixlore.dev>
In-Reply-To: <398510.patch.c09e3fbf3423@nixpkgs.nixlore.dev>
References: <398510@nixpkgs.nixlore.dev> <398510.patch.c09e3fbf3423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398510#discussion_r2044264996
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsql-injection/package.nix b/pkgs/by-name/js/jsql-injection/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +    # Install icon
> +    install -Dm444 ${icon} $out/share/icons/hicolor/scalable/apps/${pname}.svg
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

Add `sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];` to meta
