From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aldente: 1.24.1 -> 1.27.3
Date: Sun, 11 Aug 2024 16:09:34 +0000
Message-ID: <296701.c2282807810@nixpkgs.nixlore.dev>
In-Reply-To: <296701@nixpkgs.nixlore.dev>
References: <296701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296701#issuecomment-2282807810
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume `nix run github:nixos/nixpkgs/refs/pull/296701/merge#aldente` will do the trick

This probably won’t work because ‘mainProgram’ is not set for Aldente.

I think the best way check this would be checking out this PR, build the package and ‘open -a /result/Applications/Aldente.app’
