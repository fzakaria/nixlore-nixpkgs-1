From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arduino-cli: 1.0.1 -> 1.0.2, add myself as maintainer
Date: Fri, 05 Jul 2024 19:27:59 +0000
Message-ID: <324097.rc1667081149@nixpkgs.nixlore.dev>
In-Reply-To: <324097.patch.1acd392a9830@nixpkgs.nixlore.dev>
References: <324097@nixpkgs.nixlore.dev> <324097.patch.1acd392a9830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324097#discussion_r1667081149
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/arduino/arduino-cli/default.nix b/pkgs/development/embedded/arduino/arduino-cli/default.nix
> @@ -68,7 +68,7 @@ let
>        mainProgram = "arduino-cli";
>        changelog = "https://github.com/arduino/arduino-cli/releases/tag/${version}";
>        license = licenses.gpl3Only;

Maybe we need to add `asl20` to licenses: https://github.com/arduino/arduino-cli/pull/2653
