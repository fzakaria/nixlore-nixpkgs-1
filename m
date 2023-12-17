From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sassc: set meta.mainProgram
Date: Sun, 17 Dec 2023 16:51:49 +0000
Message-ID: <275017.rc1429210489@nixpkgs.nixlore.dev>
In-Reply-To: <275017.patch.12f105ce2562@nixpkgs.nixlore.dev>
References: <275017@nixpkgs.nixlore.dev> <275017.patch.12f105ce2562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275017#discussion_r1429210489
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sassc/default.nix b/pkgs/development/tools/sassc/default.nix
> @@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
>      description = "A front-end for libsass";
>      homepage = "https://github.com/sass/sassc/";
>      license = licenses.mit;
> +    mainProgram = pname;

Not sure if this matters but `rg mainProgram` shows that most packages use string literals
