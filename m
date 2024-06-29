From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 29 Jun 2024 05:17:01 +0000
Message-ID: <272380.rc1659597739@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1428605894@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1428605894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1659597739
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
> @@ -0,0 +1,137 @@
> [...]
> +    mkdir -p $out/opt/
> +    cp -r ./build/jextract $out/opt/jextract
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper "$out/opt/jextract/bin/jextract" "$out/bin/jextract"

i did just that
