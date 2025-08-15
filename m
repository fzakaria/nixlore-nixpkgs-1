From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windows11-fonts: init at 10.0.26100.1742-3, windows10-fonts: init at 10.0.19045.2006-1
Date: Fri, 15 Aug 2025 10:37:27 +0000
Message-ID: <315274.rc2278771360@nixpkgs.nixlore.dev>
In-Reply-To: <315274.patch.7cd4e5a0fcaf@nixpkgs.nixlore.dev>
References: <315274@nixpkgs.nixlore.dev> <315274.patch.7cd4e5a0fcaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315274#discussion_r2278771360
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

Question of licensing, would you have to agree to the windows license? if so should that be a thing that a user would have to configure for because it's a custom license aka a EULA?
