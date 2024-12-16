From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: undo split / re-merge library and server
Date: Mon, 16 Dec 2024 07:36:28 +0000
Message-ID: <365428.rc1886308053@nixpkgs.nixlore.dev>
In-Reply-To: <365428.rc1885839675@nixpkgs.nixlore.dev>
References: <365428@nixpkgs.nixlore.dev> <365428.rc1885839675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365428#discussion_r1886308053
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server/package.nix b/pkgs/by-name/te/technitium-dns-server/package.nix
> @@ -29,7 +50,7 @@ buildDotnetModule rec {
>    # move dependencies from TechnitiumLibrary to the expected directory
>    preBuild = ''
>      mkdir -p ../TechnitiumLibrary/bin
> -    cp -r ${technitium-dns-server-library}/lib/${technitium-dns-server-library.pname}/* ../TechnitiumLibrary/bin/
> +    cp -r ${technitium-library}/lib/TechnitiumLibrary/* ../TechnitiumLibrary/bin/

I updated the PR accordingly -- in both places. :-)
