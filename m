From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfortivpn-webview-qt: init at 1.1.2
Date: Sun, 17 Nov 2024 21:25:36 +0000
Message-ID: <283560.rc1845656341@nixpkgs.nixlore.dev>
In-Reply-To: <283560.rc1842599727@nixpkgs.nixlore.dev>
References: <283560@nixpkgs.nixlore.dev> <283560.rc1842599727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283560#discussion_r1845656341
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfortivpn-webview-qt/package.nix b/pkgs/by-name/op/openfortivpn-webview-qt/package.nix
> @@ -0,0 +1,33 @@
> +{ stdenv
> +, lib

Oh, you need to rebase on master first. I sort of wish the CI would say so... maybe I should get that fixed

And yes, I did refer to the entire file.
