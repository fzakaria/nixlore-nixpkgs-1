From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] chart-releaser: init at v1.6.1
Date: Tue, 21 May 2024 18:18:39 +0000
Message-ID: <313376.rc1608748406@nixpkgs.nixlore.dev>
In-Reply-To: <313376.patch.ac4f42209281@nixpkgs.nixlore.dev>
References: <313376@nixpkgs.nixlore.dev> <313376.patch.ac4f42209281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313376#discussion_r1608748406
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chart-releaser/package.nix b/pkgs/by-name/ch/chart-releaser/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +, makeWrapper
> +}:
> +
> +buildGoModule rec {
> +  pname = "chart-releaser";
> +  version = "1.6.1";
> +
> +  # 0102fa30dd78df0d0f8093c4607e6080972ff82d

This some kind of checksum? Do we need this comment here, is it useful?
