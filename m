From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotatsu-dl: init at v 0.5
Date: Tue, 10 Jun 2025 18:25:38 +0000
Message-ID: <375562.rc2138533891@nixpkgs.nixlore.dev>
In-Reply-To: <375562.patch.541a8b66e6ee@nixpkgs.nixlore.dev>
References: <375562@nixpkgs.nixlore.dev> <375562.patch.541a8b66e6ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375562#discussion_r2138533891
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotatsu-dl/package.nix b/pkgs/by-name/ko/kotatsu-dl/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    # Create directory for the binary
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/java
> +
> +    # Copy the JAR file to the bin directory
> +    cp $src $out/share/java/kotatsu-dl.jar
> +
> +    # Create an executable wrapper to run the JAR file

Use `makeWrapper`
