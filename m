From: "Tanja-4732" <Tanja-4732@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdf-over: init at 4.4.6
Date: Sat, 14 Jun 2025 03:15:39 +0000
Message-ID: <416443.rc2146397907@nixpkgs.nixlore.dev>
In-Reply-To: <416443.rc2145507212@nixpkgs.nixlore.dev>
References: <416443@nixpkgs.nixlore.dev> <416443.rc2145507212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416443#discussion_r2146397907
X-GitHub-Login: Tanja-4732
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdf-over/package.nix b/pkgs/by-name/pd/pdf-over/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    echo oida # authentic Austrian experience (this is important)
> +
> +    install -Dt $out/share/pdf-over pdf-over-build/pdf-over_linux-x86_64.jar

Yea, that's something I gotta figure out (how to just get the jar file without the installer)

ig the more cursed approach would be to emulate a default Linux file system hierarchy layout during the build process, run the installer in there (automated) and yoink the jar files it writes out;

But there's got to be a better way;

Imam eeep, then look into this some more later :3
