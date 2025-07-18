From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tenacity: 9.1.2 -> 9.1.4
Date: Fri, 18 Jul 2025 08:19:33 +0000
Message-ID: <403127.rc2215366542@nixpkgs.nixlore.dev>
In-Reply-To: <403127.rc2210845419@nixpkgs.nixlore.dev>
References: <403127@nixpkgs.nixlore.dev> <403127.rc2210845419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403127#discussion_r2215366542
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tenacity/default.nix b/pkgs/development/python-modules/tenacity/default.nix
> @@ -17,9 +17,11 @@ buildPythonPackage rec {
>  
>    disabled = pythonOlder "3.6";

Looking at upstream, requiring 3.9+ would be the correct thing to do, so I'm leaning towards keeping it, but not strongly.
