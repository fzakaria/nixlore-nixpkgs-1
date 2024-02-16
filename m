From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] figurine: init at 1.3.0, maintainers: add ironicbadger
Date: Fri, 16 Feb 2024 02:08:29 +0000
Message-ID: <289152.rc1491879903@nixpkgs.nixlore.dev>
In-Reply-To: <289152.patch.e759a00acfc0@nixpkgs.nixlore.dev>
References: <289152@nixpkgs.nixlore.dev> <289152.patch.e759a00acfc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289152#discussion_r1491879903
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/figurine/default.nix b/pkgs/tools/misc/figurine/default.nix

Please move this file to `pkgs/tools/misc/figurine/default.nix` to `pkgs/by-name/fi/figurine/package.nix` instead.
See https://github.com/NixOS/nixpkgs/blob/53bdd2cb6053b611acef14bb0996f98b157b3ea2/pkgs/by-name/README.md for details :)
