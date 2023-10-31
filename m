From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-icons: init at unstable-2023-08-30
Date: Tue, 31 Oct 2023 14:45:16 +0000
Message-ID: <264225.rc1377708746@nixpkgs.nixlore.dev>
In-Reply-To: <264225.patch.d26fb8f0ba5f@nixpkgs.nixlore.dev>
References: <264225@nixpkgs.nixlore.dev> <264225.patch.d26fb8f0ba5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264225#discussion_r1377708746
X-GitHub-Login: K900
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

Maybe add a comment to clarify if it's "CC-BY-SA-4.0 _and_ GPL3" or "CC-BY-SA-4.0 _or_ GPL3".
