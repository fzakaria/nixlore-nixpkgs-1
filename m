From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-icons: init at unstable-2023-08-30
Date: Tue, 31 Oct 2023 14:47:53 +0000
Message-ID: <264225.rc1377712983@nixpkgs.nixlore.dev>
In-Reply-To: <264225.rc1377708746@nixpkgs.nixlore.dev>
References: <264225@nixpkgs.nixlore.dev> <264225.rc1377708746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264225#discussion_r1377712983
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-icons/package.nix b/pkgs/by-name/co/cosmic-icons/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  dontDropIconThemeCache = true;
> +
> +  meta = with lib; {
> +    description = "System76 Cosmic icon theme for Linux";
> +    homepage = "https://github.com/pop-os/cosmic-icons";
> +    license = with licenses; [
> +      cc-by-sa-40
> +      gpl3

https://github.com/pop-os/cosmic-icons?tab=readme-ov-file
"This project has mixed licencing. You are free to copy, redistribute and/or modify aspects of this work under the terms of each licence accordingly (unless otherwise specified)." Its or I'm pretty sure.
