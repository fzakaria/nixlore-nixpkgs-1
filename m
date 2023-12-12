From: "ahirner" <ahirner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: add SystemConfiguration for darwin, fixes ld
Date: Tue, 12 Dec 2023 16:41:55 +0000
Message-ID: <273647.c1852410178@nixpkgs.nixlore.dev>
In-Reply-To: <273647@nixpkgs.nixlore.dev>
References: <273647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273647#issuecomment-1852410178
X-GitHub-Login: ahirner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix run .#vector` evaluated and ran on my nix-darwin `2.18.1` with flakes.

How to repro this [ofborg-eval](https://gist.github.com/GrahamcOfBorg/ed8ca08ea0a1c71907cce35b27373c29)?
