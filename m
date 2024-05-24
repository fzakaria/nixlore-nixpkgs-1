From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule: find build/test targets with `go list`
Date: Fri, 24 May 2024 07:19:44 +0000
Message-ID: <284568.r2076051489@nixpkgs.nixlore.dev>
In-Reply-To: <284568@nixpkgs.nixlore.dev>
References: <284568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284568#pullrequestreview-2076051489
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested those changes in some Go packages (downstream in flakes and the ones I maintain in nixpkgs). It should speed up builds / tests and I think this should be implemented (after being rebased).
