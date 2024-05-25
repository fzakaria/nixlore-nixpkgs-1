From: "waruqi" <waruqi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmake create has bug
Date: Sat, 25 May 2024 13:24:05 +0000
Message-ID: <314313.c2131267675@nixpkgs.nixlore.dev>
In-Reply-To: <314313@nixpkgs.nixlore.dev>
References: <314313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314313#issuecomment-2131267675
X-GitHub-Login: waruqi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/development/tools/build-managers/xmake/default.nix need to be modified?
> 
> And xmake-core-sv is same as libsv. Should we use the latter during building of xmake @waruqi ?

sure, libsv should be used.
