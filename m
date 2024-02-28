From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lensfun applications are missing
Date: Wed, 28 Feb 2024 11:35:06 +0000
Message-ID: <291860.c1968794218@nixpkgs.nixlore.dev>
In-Reply-To: <291860@nixpkgs.nixlore.dev>
References: <291860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291860#issuecomment-1968794218
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs/development/libraries/lensfun/default.nix` currently has `-DINSTALL_HELPER_SCRIPTS=OFF` in `cmakeFlags`.

I set this initially in c939d8f1999d0452aca081939f5a9ff743e31ec7, with the reasoning described in the commit message.

If the behaviour changed, and lensfun now can have per-user databases, and the script does the right thing, we can probably remove that option. Do you want to do some testing and open a PR?
