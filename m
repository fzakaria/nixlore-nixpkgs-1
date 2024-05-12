From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neovim: use full path in EDITOR environment variable
Date: Sun, 12 May 2024 03:14:12 +0000
Message-ID: <310982.c2106102112@nixpkgs.nixlore.dev>
In-Reply-To: <310982@nixpkgs.nixlore.dev>
References: <310982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310982#issuecomment-2106102112
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setting environmental variables to store paths is almost never a good idea because you have to re-login in order to change them
