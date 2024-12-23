From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icmptx: init at 0.2-unstable-2023-11-07
Date: Mon, 23 Dec 2024 02:22:13 +0000
Message-ID: <357574.rc1895165700@nixpkgs.nixlore.dev>
In-Reply-To: <357574.patch.45a31bb6f1e8@nixpkgs.nixlore.dev>
References: <357574@nixpkgs.nixlore.dev> <357574.patch.45a31bb6f1e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357574#discussion_r1895165700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icmptx/package.nix b/pkgs/by-name/ic/icmptx/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  passthru.tests = {
> +    inherit (nixosTests) icmptx;
> +  };
> +
> +  meta = {
> +    description = "IP-over-ICMP tunnel";
> +    homepage = "https://codeberg.org/jakkarth/icmptx";
> +    license = lib.licenses.gpl3Plus; # The README.md and the header in some program files claim GPL2 or later but the LICENSE file contains the GPL3

Why not gpl2Plus and gpl3Plus then?
