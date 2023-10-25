From: "EdSwordsmith" <EdSwordsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _0xproto: init at 1.300
Date: Wed, 25 Oct 2023 15:23:29 +0000
Message-ID: <263351.rc1371952012@nixpkgs.nixlore.dev>
In-Reply-To: <263351.rc1371891943@nixpkgs.nixlore.dev>
References: <263351@nixpkgs.nixlore.dev> <263351.rc1371891943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263351#discussion_r1371952012
X-GitHub-Login: EdSwordsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/ohxproto/default.nix b/pkgs/data/fonts/ohxproto/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "sha256-RanIMf9P2lFOF3kJS6jMlh/X6jttofbHSqFUJxWSqKk=";
> +  };
> +
> +  dontConfigure = true;
> +  dontPatch = true;
> +  dontBuild = true;
> +  dontFixup = true;
> +  doCheck = false;

I've tested it and everything works fine if I remove this. I only disabled them because they weren't used and saw it in another similar derivation here. Will remove this.
