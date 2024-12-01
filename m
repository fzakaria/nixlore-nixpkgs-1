From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-libvirt-exporter: init at 2.3.3 and add the prometheus module
Date: Sun, 01 Dec 2024 10:30:56 +0000
Message-ID: <283985.rc1864816207@nixpkgs.nixlore.dev>
In-Reply-To: <283985.patch.dff5a9370c71@nixpkgs.nixlore.dev>
References: <283985@nixpkgs.nixlore.dev> <283985.patch.dff5a9370c71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283985#discussion_r1864816207
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-libvirt-exporter/package.nix b/pkgs/by-name/pr/prometheus-libvirt-exporter/package.nix
> @@ -0,0 +1,39 @@
> +{ lib
> +, buildGoModule

Please format with the new formatter.
