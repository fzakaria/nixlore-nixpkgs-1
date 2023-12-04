From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] qt5: cross compile with a clean separation of build and host binaries
Date: Mon, 04 Dec 2023 05:45:19 +0000
Message-ID: <267311.c1837882558@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311#issuecomment-1837882558
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross on Darwin seems to be broken somewhere in toolchain atm even for [the simplest of cases](https://logs.ofborg.org/?key=nixos/nixpkgs.267311&attempt_id=dbeb1e97-8c2f-4afa-acdf-0593e88c747f).

Also #272383
