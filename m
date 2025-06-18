From: "evysgarden" <evysgarden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-docs: init at 1.4.319
Date: Wed, 18 Jun 2025 16:59:06 +0000
Message-ID: <417895.rc2155100756@nixpkgs.nixlore.dev>
In-Reply-To: <417895.rc2155076386@nixpkgs.nixlore.dev>
References: <417895@nixpkgs.nixlore.dev> <417895.rc2155076386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417895#discussion_r2155100756
X-GitHub-Login: evysgarden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulkan-docs/package.nix b/pkgs/by-name/vu/vulkan-docs/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    mkdir -p $out/share/man
> +    mv gen/out/man/man3 $out/share/man/man3
> +    mv gen/out $out/share/doc
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "The Vulkan API Specification and related tools";

sry, but u could not have linked that in the first place?

> Whatever.

Why so rude?
