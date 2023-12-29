From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protontricks: 1.10.1 -> 1.10.5
Date: Fri, 29 Dec 2023 17:44:26 +0000
Message-ID: <262553.rc1438352344@nixpkgs.nixlore.dev>
In-Reply-To: <262553.rc1418164851@nixpkgs.nixlore.dev>
References: <262553@nixpkgs.nixlore.dev> <262553.rc1418164851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262553#discussion_r1438352344
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/protontricks/steam-run.patch b/pkgs/tools/package-management/protontricks/steam-run.patch
> @@ -218,58 +211,27 @@ index 7e95af5..7dc9a29 100644
> [...]
> -@@ -72,7 +54,7 @@ def get_host_library_paths():
> +@@ -94,7 +75,7 @@
>       # Since that command is unavailable with newer Steam Runtime releases,
>       # do it ourselves here.
>       result = run(
>  -        ["/sbin/ldconfig", "-XNv"],
> -+        ["steam-run", "ldconfig", "-XNv"],
> ++        ["steam-run" "ldconfig", "-XNv"],

I don't currently have the bandwidth to further pursue this update. Let's hope someone else will pick it up.
