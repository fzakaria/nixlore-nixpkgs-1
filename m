From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: 6.6.2 -> 6.6.3
Date: Sun, 17 Dec 2023 22:01:50 +0000
Message-ID: <274497.rc1429285438@nixpkgs.nixlore.dev>
In-Reply-To: <274497.rc1429275829@nixpkgs.nixlore.dev>
References: <274497@nixpkgs.nixlore.dev> <274497.rc1429275829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274497#discussion_r1429285438
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/btrfs-progs/default.nix b/pkgs/tools/filesystems/btrfs-progs/default.nix
> @@ -9,17 +9,20 @@
> [...]
> +    hash = "sha256-9BzlP2Zz/1Ue5KP+fclgHloN3mttCRd9H6ticYq8bZo=";
>    };
>  
>    nativeBuildInputs = [
>      pkg-config
>    ] ++ [
> -    sphinx
> +    (python3.withPackages (ps: with ps; [

Proposed the PR as https://github.com/NixOS/nixpkgs/pull/275078
