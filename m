From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkrun-efi: init at 1.15.1, krunkit: init at 1.0.0 (Supersedes #416870)
Date: Sat, 27 Sep 2025 08:48:07 +0000
Message-ID: <417062.rc2384000028@nixpkgs.nixlore.dev>
In-Reply-To: <417062.rc2366229730@nixpkgs.nixlore.dev>
References: <417062@nixpkgs.nixlore.dev> <417062.rc2366229730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417062#discussion_r2384000028
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libkrun-efi/package.nix b/pkgs/by-name/li/libkrun-efi/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +      hash = "sha256-M/buj97QUeY6CYeW0VICD5F6FBPi9ATPGHpNA48xL3o=";
> +    };
> +
> +    separateDebugInfo = true;
> +
> +    buildInputs = [
> +      libepoxy
> +      moltenvk.dev

That's true for many packages, but generally all inputs are included in inputs unless you explicitly specify.  It's usually a sign of something going wrong when you need to specify like this.
