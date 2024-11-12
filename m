From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.python-multipart: 0.0.12 -> 0.0.17
Date: Tue, 12 Nov 2024 13:25:30 +0000
Message-ID: <355304.rc1838097761@nixpkgs.nixlore.dev>
In-Reply-To: <355304.patch.22ab04ce6b1c@nixpkgs.nixlore.dev>
References: <355304@nixpkgs.nixlore.dev> <355304.patch.22ab04ce6b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355304#discussion_r1838097761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-multipart/default.nix b/pkgs/development/python-modules/python-multipart/default.nix
> @@ -50,8 +48,9 @@ buildPythonPackage rec {
>    };
>  
>    meta = with lib; {
> +    changelog = "https://github.com/Kludex/python-multipart/blob/${src.rev}/CHANGELOG.md";

src.rev is probably wrong here
