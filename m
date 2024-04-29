From: "kotatsuyaki" <kotatsuyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdotool: init at 0.2.1
Date: Mon, 29 Apr 2024 14:45:17 +0000
Message-ID: <307393.rc1583211447@nixpkgs.nixlore.dev>
In-Reply-To: <307393.rc1583160315@nixpkgs.nixlore.dev>
References: <307393@nixpkgs.nixlore.dev> <307393.rc1583160315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307393#discussion_r1583211447
X-GitHub-Login: kotatsuyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/3rdparty/kdotool/default.nix b/pkgs/desktops/plasma-5/3rdparty/kdotool/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "kdotool";
> +  version = "0.2.1";
> +in rustPlatform.buildRustPackage {
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "jinliu";
> +    repo = pname;

Replaced `pname` with a hardcoded string.
