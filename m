From: "boldikoller" <boldikoller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbvisualizer: init at 24.2.4
Date: Tue, 03 Dec 2024 12:07:37 +0000
Message-ID: <344225.rc1867608030@nixpkgs.nixlore.dev>
In-Reply-To: <344225.rc1852972920@nixpkgs.nixlore.dev>
References: <344225@nixpkgs.nixlore.dev> <344225.rc1852972920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344225#discussion_r1867608030
X-GitHub-Login: boldikoller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbvisualizer/package.nix b/pkgs/by-name/db/dbvisualizer/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    cp -a . $out
> +
> +    mkdir -p $out/share/icons/hicolor/128x128/apps
> +    ln -s $out/resources/images/tool/dbvis-icon128x128.png \
> +      $out/share/icons/hicolor/128x128/apps/dbvisualizer.png
> +
> +    ln -s $out/dbvis $out/bin/
> +    wrapProgram $out/bin/dbvis --set INSTALL4J_JAVA_HOME ${temurin-jre-bin-17}

Is this something I should change or was that more so just asking in general?
