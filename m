From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/luksroot: add fido2luks options
Date: Sun, 31 Dec 2023 19:13:11 +0000
Message-ID: <263631.r1799685823@nixpkgs.nixlore.dev>
In-Reply-To: <263631@nixpkgs.nixlore.dev>
References: <263631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263631#pullrequestreview-1799685823
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me, but would be nice if you could add a test to `nixos/tests/installer.nix` since that's the place where all the people shove there luksroot tests.. sorry that I didn't review earlier, didn't mean to get this stuck. Adding a test seems kinda important since you don't want to lock people out of there data by breaking this module.
