From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notonoto: fix font installation issues, notonoto-hs: init at 0.0.3
Date: Mon, 03 Feb 2025 19:05:06 +0000
Message-ID: <359496.rc1939887725@nixpkgs.nixlore.dev>
In-Reply-To: <359496.rc1939311730@nixpkgs.nixlore.dev>
References: <359496@nixpkgs.nixlore.dev> <359496.rc1939311730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359496#discussion_r1939887725
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notonoto/package.nix b/pkgs/by-name/no/notonoto/package.nix
> @@ -14,10 +26,24 @@ stdenvNoCC.mkDerivation rec {
>      hash = "sha256-1dbx4yC8gL41OEAE/LNDyoDb4xhAwV5h8oRmdlPULUo=";
>    };
>  
> +  buildInputs = [

As I make the changes, is there a way to add variants cause I cannot build all the other options from source?
