From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esbuild: 0.27.2 -> 0.28.2
Date: Thu, 21 Aug 2025 10:36:11 +0000
Message-ID: <423375.c3209987484@nixpkgs.nixlore.dev>
In-Reply-To: <423375@nixpkgs.nixlore.dev>
References: <423375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423375#issuecomment-3209987484
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay on this. I looked into things and in the end removing `esbuild` as a deno check phase dependency seems best & we only needed to skip 1 integration test.
It should also speed up nixpkgs-review times for `esbuild` significantly :slightly_smiling_face: 
I'll put the PR up soon
