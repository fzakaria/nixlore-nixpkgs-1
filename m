From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkrun-efi: init at 1.15.1, krunkit: init at 1.0.0 (Supersedes #416870)
Date: Sun, 21 Sep 2025 13:24:14 +0000
Message-ID: <417062.rc2366229730@nixpkgs.nixlore.dev>
In-Reply-To: <417062.patch.a8464be051fe@nixpkgs.nixlore.dev>
References: <417062@nixpkgs.nixlore.dev> <417062.patch.a8464be051fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417062#discussion_r2366229730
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

You definitely need to explicitly specify the dev output here?
