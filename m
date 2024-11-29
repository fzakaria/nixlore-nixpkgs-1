From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enchant: fix broken release URL
Date: Fri, 29 Nov 2024 09:24:04 +0000
Message-ID: <360079.rc1863214925@nixpkgs.nixlore.dev>
In-Reply-To: <360079.patch.fc89c62ec75d@nixpkgs.nixlore.dev>
References: <360079@nixpkgs.nixlore.dev> <360079.patch.fc89c62ec75d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360079#discussion_r1863214925
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/enchant/2.x.nix b/pkgs/development/libraries/enchant/2.x.nix
> @@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" "dev" ];
>  
>    src = fetchurl {

Why is it not `fetchFromGitHub`? https://github.com/AbiWord/enchant/tags has this version. Was there any previous context about not doing this?
