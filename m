From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update leptosfmt v0.1.18 -> v0.1.30
Date: Sat, 31 Aug 2024 02:42:14 +0000
Message-ID: <333046.rc1739588513@nixpkgs.nixlore.dev>
In-Reply-To: <333046.patch.555e526b33a0@nixpkgs.nixlore.dev>
References: <333046@nixpkgs.nixlore.dev> <333046.patch.555e526b33a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333046#discussion_r1739588513
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/leptosfmt/default.nix b/pkgs/development/tools/rust/leptosfmt/default.nix
> @@ -1,20 +1,22 @@
> +with import <nixpkgs> {};

Wait, I missed this. Could you remove it, please.
