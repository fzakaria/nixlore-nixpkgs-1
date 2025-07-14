From: "quinneden" <quinneden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkrun-efi: init at 1.15.1, krunkit: init at 1.0.0 (Supersedes #416870)
Date: Mon, 14 Jul 2025 19:42:13 +0000
Message-ID: <417062.rc2205673973@nixpkgs.nixlore.dev>
In-Reply-To: <417062@nixpkgs.nixlore.dev>
References: <417062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417062#discussion_r2205673973
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libkrun-efi/virglrenderer-override.nix b/pkgs/by-name/li/libkrun-efi/virglrenderer-override.nix
> @@ -0,0 +1,20 @@
> +final: prev:

My mistake, forgot to remove it when I added the `virglrenderer` override inline in `package.nix`.
