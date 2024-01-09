From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protontricks: 1.10.1 -> 1.11.0
Date: Tue, 09 Jan 2024 21:23:16 +0000
Message-ID: <279749.rc1446627890@nixpkgs.nixlore.dev>
In-Reply-To: <279749.patch.a7b4a999ec55@nixpkgs.nixlore.dev>
References: <279749@nixpkgs.nixlore.dev> <279749.patch.a7b4a999ec55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279749#discussion_r1446627890
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/protontricks/steam-run.patch b/pkgs/tools/package-management/protontricks/steam-run.patch
> @@ -1,470 +1,65 @@
> [...]
> -     Get host library paths to use when creating the LD_LIBRARY_PATH environment
> -@@ -72,7 +54,7 @@ def get_host_library_paths():
> +@@ -99,7 +99,7 @@ def get_host_library_paths():
>       # Since that command is unavailable with newer Steam Runtime releases,
>       # do it ourselves here.
>       result = run(
>  -        ["/sbin/ldconfig", "-XNv"],
> -+        ["steam-run", "ldconfig", "-XNv"],

now that you don't wrap the PATH with steam-run, this is not guaranteed to work
