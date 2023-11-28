From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-server: fix build with clang 12+
Date: Tue, 28 Nov 2023 22:45:19 +0000
Message-ID: <270634.c1830877531@nixpkgs.nixlore.dev>
In-Reply-To: <270634@nixpkgs.nixlore.dev>
References: <270634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270634#issuecomment-1830877531
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like the build is [failing](https://logs.ofborg.org/?key=nixos/nixpkgs.270634&attempt_id=d38d5c6a-2a4d-421d-802e-7c8ad52e7a71) for rocksdb on darwin before the link step.
