From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jsql-injection: init at 0.112
Date: Tue, 15 Apr 2025 11:50:18 +0000
Message-ID: <398510.rc2044346430@nixpkgs.nixlore.dev>
In-Reply-To: <398510.rc2044264996@nixpkgs.nixlore.dev>
References: <398510@nixpkgs.nixlore.dev> <398510.rc2044264996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398510#discussion_r2044346430
X-GitHub-Login: Masrkai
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

why is it important or relevant ? (just for learning)
