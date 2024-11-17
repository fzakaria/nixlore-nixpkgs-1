From: "jonboh" <jonboh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfortivpn-webview-qt: init at 1.1.2
Date: Sun, 17 Nov 2024 20:06:07 +0000
Message-ID: <283560.rc1845618659@nixpkgs.nixlore.dev>
In-Reply-To: <283560.rc1842599727@nixpkgs.nixlore.dev>
References: <283560@nixpkgs.nixlore.dev> <283560.rc1842599727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283560#discussion_r1845618659
X-GitHub-Login: jonboh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfortivpn-webview-qt/package.nix b/pkgs/by-name/op/openfortivpn-webview-qt/package.nix
> @@ -0,0 +1,33 @@
> +{ stdenv
> +, lib

I've reformat running `nix-shell` on the root of nixpkgs and then `nixfmt pkgs/by-name/op/openfortivpn-webview-qt/package.nix`.
the lines you highlighted did not change, but maybe you meant to just refer to the whole file
