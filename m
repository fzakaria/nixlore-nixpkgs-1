From: "lgehr" <lgehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_pgvecto-rs_0.3.0_=E2=86=92_0.4.0?=
Date: Sat, 13 Sep 2025 14:03:23 +0000
Message-ID: <381551.c3288411370@nixpkgs.nixlore.dev>
In-Reply-To: <381551@nixpkgs.nixlore.dev>
References: <381551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381551#issuecomment-3288411370
X-GitHub-Login: lgehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@diogotcorreia @Scrumplex are there any plans to backport the VectorChord support for immich to nixos-25.05? Currently Immich on 25.05 with PG 17 refuses to evaluate (because of broken pgvecto-rs-0.3.0). Immich on 25.05 is on 1.141 (so it supports vchord) but there is no way to enable it.
