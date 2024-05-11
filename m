From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lix: init at 2.90-beta.1
Date: Sat, 11 May 2024 20:31:55 +0000
Message-ID: <310194.rc1597503634@nixpkgs.nixlore.dev>
In-Reply-To: <310194.rc1597499128@nixpkgs.nixlore.dev>
References: <310194@nixpkgs.nixlore.dev> <310194.rc1597499128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310194#discussion_r1597503634
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -0,0 +1,48 @@
> +{ lib

Multi-version packages doesn't have a `by-name` version. But yep, we can apply the new RFC for the formatting.
