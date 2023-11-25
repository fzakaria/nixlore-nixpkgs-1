From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prusa-slicer: 2.6.1 -> 2.7.0
Date: Sat, 25 Nov 2023 14:47:03 +0000
Message-ID: <269758.rc1405129339@nixpkgs.nixlore.dev>
In-Reply-To: <269758@nixpkgs.nixlore.dev>
References: <269758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269758#discussion_r1405129339
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbgcode/default.nix b/pkgs/development/libraries/libbgcode/default.nix
> @@ -0,0 +1,35 @@
> +{ lib

new package should be in pkgs/by-name/ and also wont need a top-level entry
