From: "jdev082" <jdev082@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catalyst-browser: init at 3.9.4
Date: Wed, 06 Nov 2024 00:47:45 +0000
Message-ID: <350552.rc1830254205@nixpkgs.nixlore.dev>
In-Reply-To: <350552.rc1829967552@nixpkgs.nixlore.dev>
References: <350552@nixpkgs.nixlore.dev> <350552.rc1829967552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350552#discussion_r1830254205
X-GitHub-Login: jdev082
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catalyst/package.nix b/pkgs/by-name/ca/catalyst/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +      --add-flags $out/share/${pname}/resources/app.asar \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc ]}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "A minimal, functional, and customizable user-focused FOSS web browser ";
> +    homepage = "https://getcatalyst.eu.org";
> +    license = licenses.mit;

The Catalyst 5 Alpha uses QtWebEngine, this is Catalyst 3. I will make the other requested changes.
