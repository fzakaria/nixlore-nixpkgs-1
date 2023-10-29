From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvterm-neovim: 0.3.2 -> 0.3.3
Date: Sun, 29 Oct 2023 15:37:48 +0000
Message-ID: <264096.c1784146594@nixpkgs.nixlore.dev>
In-Reply-To: <264096@nixpkgs.nixlore.dev>
References: <264096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264096#issuecomment-1784146594
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a recent change to where the library lives so a PR might still make sense but it should target staging (dont forget to mark this as draft when doing so) https://github.com/neovim/neovim/commit/8405649f92a8a8eb254944eca15e8b0169cbb6fb .
This means the upstream neovim flake might be broken for a while unless a temporary patch exists. Can be fixed in the non-official overlay too.
