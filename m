From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dangerzone: init at 0.9.1
Date: Sat, 10 May 2025 16:01:23 +0000
Message-ID: <405920.rc2083227626@nixpkgs.nixlore.dev>
In-Reply-To: <405920.patch.45f95df711b8@nixpkgs.nixlore.dev>
References: <405920@nixpkgs.nixlore.dev> <405920.patch.45f95df711b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405920#discussion_r2083227626
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dangerzone/package.nix b/pkgs/by-name/da/dangerzone/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    cp install/linux/press.freedom.dangerzone.png $out/share/icons/hicolor/64x64/
> +  '';
> +
> +  meta = {
> +    description = "Convert potentially dangerous documents or images to safe PDFs";
> +    homepage = "https://dangerzone.rocks/";
> +    license = lib.licenses.agpl3Only;
> +    platforms = lib.platforms.linux;

Specifying aarch64- and x86-only sounds good – but given the container image is called `container-0.9.0-i686.tar`, I will assume it works on i686 too, unless you have reason to believe otherwise.
