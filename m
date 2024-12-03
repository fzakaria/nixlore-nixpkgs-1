From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: `runPhase` returns status
Date: Tue, 03 Dec 2024 16:51:59 +0000
Message-ID: <330751.c2515091025@nixpkgs.nixlore.dev>
In-Reply-To: <330751@nixpkgs.nixlore.dev>
References: <330751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330751#issuecomment-2515091025
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bisect says https://github.com/NixOS/nixpkgs/commit/8e1442adb28858e61d893f943f844d0ce688f2e6 `Add return value to runPhase bash function in stdenv` broke `systemdMinimal` in `staging`.

Indeed it did. I'm taking a look, but I welcome all sorts of help.
