From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Tue, 06 Feb 2024 19:09:36 +0000
Message-ID: <286522.rc1480418219@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478595566@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478595566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1480418219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/plasma-workspace/default.nix b/pkgs/kde/plasma/plasma-workspace/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "plasma-workspace";
> +
> +  patches = [
> +    (substituteAll {
> +      src = ./tool-paths.patch;
> +      xmessage = "${lib.getBin xorg.xmessage}/bin/xmessage";
> +      xsetroot = "${lib.getBin xorg.xsetroot}/bin/xsetroot";
> +      qdbus = "${lib.getBin qttools}/bin/qdbus";

I must admit I only looked at the other two but fine to keep as is.
