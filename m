From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windows11-fonts: init at 10.0.26100.1742-3, windows10-fonts: init at 10.0.19045.2006-1
Date: Fri, 15 Aug 2025 10:39:37 +0000
Message-ID: <315274.rc2278773830@nixpkgs.nixlore.dev>
In-Reply-To: <315274.rc2278771360@nixpkgs.nixlore.dev>
References: <315274@nixpkgs.nixlore.dev> <315274.rc2278771360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315274#discussion_r2278773830
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windows11-fonts/package.nix b/pkgs/by-name/wi/windows11-fonts/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Some TrueType fonts from ${os} (Arial, Bahnschrift, Calibri, ...)";
> +    homepage = "https://learn.microsoft.com/typography/";
> +    license = lib.licenses.unfree;

Would say we need to do the same as the msvc sdk by adding the windows licence to config.nix like https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/windows/msvcSdk/default.nix if this is the case
