From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pwvucontrol: 0.4.2 -> 0.4.3
Date: Thu, 20 Jun 2024 04:02:59 +0000
Message-ID: <321062.rc1646896609@nixpkgs.nixlore.dev>
In-Reply-To: <321062.rc1646751978@nixpkgs.nixlore.dev>
References: <321062@nixpkgs.nixlore.dev> <321062.rc1646751978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321062#discussion_r1646896609
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pwvucontrol/default.nix b/pkgs/applications/audio/pwvucontrol/default.nix
> @@ -63,21 +58,16 @@ stdenv.mkDerivation rec {
>    ];
>  
>    buildInputs = [

wrapGAppsHook4 propagates gtk4. If the user tries to override gtk4 something weird will happen, so I removed it.
