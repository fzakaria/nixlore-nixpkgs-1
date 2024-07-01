From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Adding Filius - Computer Network Simulator.
Date: Mon, 01 Jul 2024 18:55:34 +0000
Message-ID: <318005.rc1661429759@nixpkgs.nixlore.dev>
In-Reply-To: <318005@nixpkgs.nixlore.dev>
References: <318005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318005#discussion_r1661429759
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    cp -r . $CUSTOM_LIBS/
> +
> +    makeWrapper ${jre}/bin/java $out/bin/filius \
> +      --add-flags "-Duser.dir=$CUSTOM_LIBS/" \
> +      --add-flags "-Xmx512M" \
> +      --add-flags "-jar $JAR" \
> +      --add-flags '-n -wd $HOME' \
> +      --set _JAVA_OPTIONS '-Dawt.useSystemAAFontSettings=lcd'

oh, does this fix the aliased text?
