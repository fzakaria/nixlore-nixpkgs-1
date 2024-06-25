From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reposilite: init at 3.5.13
Date: Tue, 25 Jun 2024 19:39:38 +0000
Message-ID: <320832.rc1653456868@nixpkgs.nixlore.dev>
In-Reply-To: <320832.patch.58a9a97b34fa@nixpkgs.nixlore.dev>
References: <320832@nixpkgs.nixlore.dev> <320832.patch.58a9a97b34fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320832#discussion_r1653456868
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reposilite/package.nix b/pkgs/by-name/re/reposilite/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    cp $src $out/lib/reposilite
> +
> +    makeWrapper ${jre_headless}/bin/java $out/bin/reposilite \
> +      --add-flags "-Xmx40m -jar $out/lib/reposilite"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Lightweight and easy-to-use repository management software dedicated for the Maven based artifacts in the JVM ecosystem 📦";

Let's not use emojis here
