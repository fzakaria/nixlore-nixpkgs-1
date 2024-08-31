From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 2
Date: Sat, 31 Aug 2024 13:23:26 +0000
Message-ID: <335618.c2322896336@nixpkgs.nixlore.dev>
In-Reply-To: <335618@nixpkgs.nixlore.dev>
References: <335618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335618#issuecomment-2322896336
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the evaluation of fcitx5: https://github.com/NixOS/nixpkgs/pull/338621
