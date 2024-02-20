From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.6.2 for x86_64-darwin
Date: Tue, 20 Feb 2024 20:21:54 +0000
Message-ID: <289999.rc1496445069@nixpkgs.nixlore.dev>
In-Reply-To: <289999.patch.a5c2fa9641a0@nixpkgs.nixlore.dev>
References: <289999@nixpkgs.nixlore.dev> <289999.patch.a5c2fa9641a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289999#discussion_r1496445069
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -1,149 +1,234 @@
> [...]
> +    # with the addition of a libexec directory and a Nix-style binary wrapper.
> +
> +    # Almost all libs in the package appear to be VMware proprietary except for
> +    # libgoogleurl and libcurl. The rest of the libraries that the installer
> +    # extracts are omitted here, and provided in buildInputs. Since libcurl
> +    # depends on VMware's OpenSSL, both libs are still used.
> +    # FIXME: Replace libgoogleurl? Possibly from Chromium?
> +    # FIXME: Tell VMware to use a modern version of OpenSSL. ovftol uses 1.0.2.

ovftool*
