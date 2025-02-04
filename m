From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: create multi-output derivation
Date: Tue, 04 Feb 2025 08:05:33 +0000
Message-ID: <352757.r2592030379@nixpkgs.nixlore.dev>
In-Reply-To: <352757@nixpkgs.nixlore.dev>
References: <352757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352757#pullrequestreview-2592030379
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm all in favor of this. Since all the binaries are actually used at build-time, it would make sense to move those from `out` to `dev` in my opinion.
