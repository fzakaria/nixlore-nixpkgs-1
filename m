From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdf-over: init at 4.4.6
Date: Fri, 13 Jun 2025 16:41:56 +0000
Message-ID: <416443.rc2145507477@nixpkgs.nixlore.dev>
In-Reply-To: <416443.patch.934296585c0e@nixpkgs.nixlore.dev>
References: <416443@nixpkgs.nixlore.dev> <416443.patch.934296585c0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416443#discussion_r2145507477
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdf-over/package.nix b/pkgs/by-name/pd/pdf-over/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    runHook preInstall
> +
> +    echo oida # authentic Austrian experience (this is important)
> +
> +    install -Dt $out/share/pdf-over pdf-over-build/pdf-over_linux-x86_64.jar
> +
> +    makeWrapper ${lib.getExe jre} $out/bin/pdf-over \
> +      --add-flags "-jar $out/share/pdf-over/pdf-over_linux-x86_64.jar" \

Also here
