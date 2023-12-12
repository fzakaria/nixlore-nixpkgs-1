From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clisp: fix build
Date: Tue, 12 Dec 2023 00:53:10 +0000
Message-ID: <273677.c1851131565@nixpkgs.nixlore.dev>
In-Reply-To: <273677@nixpkgs.nixlore.dev>
References: <273677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273677#issuecomment-1851131565
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To see if you also reproduce this issue, run `nix-build -I nixpkgs=flake:github:nixos/nixpkgs '<nixpkgs>' -A clisp --check`
