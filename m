From: "jacobkoziej" <jacobkoziej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scopy: init at 2.0.0
Date: Tue, 01 Jul 2025 21:20:38 +0000
Message-ID: <421614.rc2178549325@nixpkgs.nixlore.dev>
In-Reply-To: <421614.patch.050b2a1f1ba4@nixpkgs.nixlore.dev>
References: <421614@nixpkgs.nixlore.dev> <421614.patch.050b2a1f1ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421614#discussion_r2178549325
X-GitHub-Login: jacobkoziej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scopy/package.nix b/pkgs/by-name/sc/scopy/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://analogdevicesinc.github.io/scopy/";
> +    description = "Software oscilloscope and signal analysis toolset";
> +    license = licenses.gpl3;
> +    platforms = [
> +      "aarch64-linux"
> +      "armv7a-linux"

Someone more familiar with armv7x will have to chime in as I'm unsure if I should add `armv7l-linux` here. Furthermore, I don't know if there is a way to ensure a target platform supports hard float binaries.
