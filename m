From: "leomeinel" <leomeinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: glibc-locales
Date: Sun, 17 Mar 2024 07:32:25 +0000
Message-ID: <295433.c2002345643@nixpkgs.nixlore.dev>
In-Reply-To: <295433@nixpkgs.nixlore.dev>
References: <295433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295433#issuecomment-2002345643
X-GitHub-Login: leomeinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could someone help me with what `/build/build/../glibc-2.38/configure` refers to? I assume that it's a path to a script, but I've never heard of `/build` under nixos.

Maybe I have chosen the wrong mount options, even though that's unlikely since the rebuild worked 3 months ago.

EDIT: As I have mentioned before, I'm pretty clueless when it comes to nixos packaging, but the error suggests that it has to do something with a file in [stdenv-linux](https://github.com/NixOS/nixpkgs/tree/master/pkgs/stdenv/linux), is that correct?
