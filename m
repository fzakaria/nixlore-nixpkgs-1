From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-policy-agent: 0.70.0 -> 1.1.0, matrix-authentication-service: 0.12.0 -> 0.13.0
Date: Fri, 24 Jan 2025 15:03:23 +0000
Message-ID: <374272.c2612745439@nixpkgs.nixlore.dev>
In-Reply-To: <374272@nixpkgs.nixlore.dev>
References: <374272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374272#issuecomment-2612745439
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can ignore the bot PR for now or draft it. :slightly_smiling_face: 

The build error is due to the v0 v1 migration.

We can either try pull the commits which move to `v1` and see if that works

https://github.com/element-hq/matrix-authentication-service/commit/881c6df5cc1719ac86efe42c3f49bf898f3fd243

Or I can make a separte patch just based on the `opa fmt --v0-v1 -w ./policies` output. Or maybe attaching `--v0-compatible` to the build would work
