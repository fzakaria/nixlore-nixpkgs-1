From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pwvucontrol: 0.4.2 -> 0.4.3
Date: Wed, 19 Jun 2024 23:24:57 +0000
Message-ID: <321062.rc1646751978@nixpkgs.nixlore.dev>
In-Reply-To: <321062.patch.f285e7e53849@nixpkgs.nixlore.dev>
References: <321062@nixpkgs.nixlore.dev> <321062.patch.f285e7e53849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321062#discussion_r1646751978
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pwvucontrol/default.nix b/pkgs/applications/audio/pwvucontrol/default.nix
> @@ -63,21 +58,16 @@ stdenv.mkDerivation rec {
>    ];
>  
>    buildInputs = [

It builds fine without `gtk4`? How does it work?

(I don't have a graphical NixOS machine right now... closing https://github.com/NixOS/nixpkgs/pull/320117)
