From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Sun, 26 Jan 2025 13:48:46 +0000
Message-ID: <294622.rc1929780523@nixpkgs.nixlore.dev>
In-Reply-To: <294622.rc1929712462@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev> <294622.rc1929712462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#discussion_r1929780523
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xephem/package.nix b/pkgs/by-name/xe/xephem/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  meta = {
> +    description = "The Serious Interactive Astronomical Software Ephemeris";
> +    mainProgram = "xephem";
> +    homepage = "https://xephem.github.io/XEphem/Site/xephem.html";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ EstebanMacanek ];
> +    platforms = lib.platforms.unix;

is there any way i can patch this?
would this help: https://nixos.org/manual/nixpkgs/stable/#cross-qa-fails-to-find-binutils?
