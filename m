From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: removed insecure and redundant dependency
Date: Fri, 17 Jan 2025 16:25:19 +0000
Message-ID: <374566.rc1920441425@nixpkgs.nixlore.dev>
In-Reply-To: <374566.patch.bb327861ef7e@nixpkgs.nixlore.dev>
References: <374566@nixpkgs.nixlore.dev> <374566.patch.bb327861ef7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374566#discussion_r1920441425
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peazip/package.nix b/pkgs/by-name/pe/peazip/package.nix
> @@ -72,7 +72,6 @@ stdenv.mkDerivation rec {
>      wrapProgram $out/lib/peazip/peazip --prefix PATH : ${
>        lib.makeBinPath [
>          _7z
> -        archiver

Need to remove `archiver` from the top of the file as well
