From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ebpf-exporter: init at 2.4.2 and add module
Date: Wed, 03 Apr 2024 15:45:02 +0000
Message-ID: <301253.rc1550003381@nixpkgs.nixlore.dev>
In-Reply-To: <301253@nixpkgs.nixlore.dev>
References: <301253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301253#discussion_r1550003381
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/ebpf-exporter.nix b/pkgs/servers/monitoring/prometheus/ebpf-exporter.nix
> @@ -0,0 +1,55 @@
> +{ lib
> +, stdenv

Unused binding `stdenv`
