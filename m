From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib60870: init at 2.3.2
Date: Sun, 24 Mar 2024 10:41:09 +0000
Message-ID: <298583.rc1536786640@nixpkgs.nixlore.dev>
In-Reply-To: <298583.patch.1a4591f71467@nixpkgs.nixlore.dev>
References: <298583@nixpkgs.nixlore.dev> <298583.patch.1a4591f71467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298583#discussion_r1536786640
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lib60870/package.nix b/pkgs/by-name/li/lib60870/package.nix
> @@ -0,0 +1,28 @@
> +{ cmake
> +, lib
> +, stdenv
> +, fetchzip
> +}:
> +stdenv.mkDerivation {
> +  pname = "lib60870";
> +  version = "2.3.1";

Newest version is 2.3.2 from https://github.com/mz-automation/lib60870/releases
