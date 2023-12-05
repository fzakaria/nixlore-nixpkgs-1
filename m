From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-atlas-exporter: init at 1.0.4
Date: Tue, 05 Dec 2023 22:55:51 +0000
Message-ID: <272311.rc1416375315@nixpkgs.nixlore.dev>
In-Reply-To: <272311.patch.acf19ab36fbe@nixpkgs.nixlore.dev>
References: <272311@nixpkgs.nixlore.dev> <272311.patch.acf19ab36fbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272311#discussion_r1416375315
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/atlas-exporter.nix b/pkgs/servers/monitoring/prometheus/atlas-exporter.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildGoModule, fetchFromGitHub, nixosTests }:

```suggestion
{ lib, buildGoModule, fetchFromGitHub }:
```
