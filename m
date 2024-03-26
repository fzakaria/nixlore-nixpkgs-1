From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glas: init at 0.2.2
Date: Tue, 26 Mar 2024 15:49:51 +0000
Message-ID: <298321.rc1539536802@nixpkgs.nixlore.dev>
In-Reply-To: <298321.rc1539222308@nixpkgs.nixlore.dev>
References: <298321@nixpkgs.nixlore.dev> <298321.rc1539222308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298321#discussion_r1539536802
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glas/package.nix b/pkgs/by-name/gl/glas/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    $out/bin/glas --help > /dev/null
> +  '';
> +
> +  meta = with lib; {
> +    description = "A language server for the Gleam programming language.";
> +    homepage = "https://github.com/maurobalbi/glas";
> +    changelog = "https://github.com/maurobalbi/glas/tag/v${version}";
> +    license = with lib.licenses; [

removed `with lib;` as I remember that being unadvised.
