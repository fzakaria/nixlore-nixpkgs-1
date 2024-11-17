From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoho-mail: init
Date: Sun, 17 Nov 2024 17:34:05 +0000
Message-ID: <291451.rc1845545822@nixpkgs.nixlore.dev>
In-Reply-To: <291451.patch.3581a17928b0@nixpkgs.nixlore.dev>
References: <291451@nixpkgs.nixlore.dev> <291451.patch.3581a17928b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291451#discussion_r1845545822
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail/package.nix b/pkgs/by-name/zo/zoho-mail/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  src = fetchurl {
> +    url = "https://downloads.zohocdn.com/zmail-desktop/linux/zoho-mail-desktop-lite-installer-x64-v${version}.deb";
> +    hash = "sha256-+c5RyymxeL0vppQpA+zceIlQ8336TLhmFgdgINTAQaY=";
> +  };
> +
> +  nativeBuildInputs = [ autoPatchelfHook wrapGAppsHook ];
> +
> +	dontWrapGApps = true;

Please remove all tabs. Use two spaces.
