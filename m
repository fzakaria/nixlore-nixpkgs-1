From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] perl: enableParallelBuilding when not crossCompiling
Date: Fri, 01 Mar 2024 15:37:07 +0000
Message-ID: <292588.c1973403018@nixpkgs.nixlore.dev>
In-Reply-To: <292588@nixpkgs.nixlore.dev>
References: <292588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292588#issuecomment-1973403018
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only good way to test this is to have it built in hydra for real.

Not quite sure what you mean here: testing this change on different environments before its built and tested on hydra is clearly useful. Does hydra have any additional effects on parallel builds?
