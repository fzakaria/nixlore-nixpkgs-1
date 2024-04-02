From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: move LICENSE.txt
Date: Tue, 02 Apr 2024 09:47:06 +0000
Message-ID: <300901.rc1547519096@nixpkgs.nixlore.dev>
In-Reply-To: <300901.patch.b64bb8112960@nixpkgs.nixlore.dev>
References: <300901@nixpkgs.nixlore.dev> <300901.patch.b64bb8112960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300901#discussion_r1547519096
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bambu-studio/default.nix b/pkgs/applications/misc/bambu-studio/default.nix
> @@ -166,6 +166,10 @@ stdenv.mkDerivation rec {
>      )
>    '';
>  
> +  postInstall = ''
> +    rm $out/LICENSE.txt

instead of removing it, how about moving it ?

also, there should be a comment explaining the reasoning
