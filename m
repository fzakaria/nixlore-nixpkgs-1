From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-bin: enable for darwin
Date: Mon, 28 Apr 2025 02:36:59 +0000
Message-ID: <400246.rc2062814453@nixpkgs.nixlore.dev>
In-Reply-To: <400246.patch.eecf05db12e7@nixpkgs.nixlore.dev>
References: <400246@nixpkgs.nixlore.dev> <400246.patch.eecf05db12e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400246#discussion_r2062814453
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/update.nix b/pkgs/applications/networking/browsers/firefox-bin/update.nix
> @@ -60,27 +60,28 @@ writeScript "update-${pname}" ''
> [...]
>    cat > $tmpfile <<EOF
>    {
>      version = "$version";
>      sources = [
>    EOF
> -  for arch in linux-x86_64 linux-i686 linux-aarch64; do
> +  for arch in linux-x86_64 linux-i686 linux-aarch64 mac; do
>      # retriving a list of all tarballs for each arch

technically not a tarball for darwin; not sure if worth updating the comment though with these details
