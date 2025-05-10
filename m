From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dangerzone: init at 0.9.1
Date: Sat, 10 May 2025 16:01:14 +0000
Message-ID: <405920.rc2083227515@nixpkgs.nixlore.dev>
In-Reply-To: <405920.patch.45f95df711b8@nixpkgs.nixlore.dev>
References: <405920@nixpkgs.nixlore.dev> <405920.patch.45f95df711b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405920#discussion_r2083227515
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dangerzone/package.nix b/pkgs/by-name/da/dangerzone/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    description = "Convert potentially dangerous documents or images to safe PDFs";
> +    homepage = "https://dangerzone.rocks/";
> +    license = lib.licenses.agpl3Only;
> +    platforms = lib.platforms.linux;
> +    maintainers = [ lib.maintainers.keysmashes ];
> +    sourceProvenance = [
> +      lib.sourceTypes.fromSource
> +      lib.sourceTypes.binaryNativeCode # prebuilt container image is downloaded

Done! (I didn't realise you could just pass `meta` attributes to fetchers, that's useful.)
