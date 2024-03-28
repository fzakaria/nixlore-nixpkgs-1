From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Thu, 28 Mar 2024 19:47:19 +0000
Message-ID: <282912.c2025987376@nixpkgs.nixlore.dev>
In-Reply-To: <282912@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#issuecomment-2025987376
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love to understand what happened here (EDIT: and I'd like to, so I can be a better reviewer going forward).

I'm using this PR in an actual (`aarch64-linux`) system that is building and working fine, have also tested it on `aarch64-darwin`, and just build it on `x86_64-linux` as well. Why is it failing to build for `nixpkgs-review` (which I've also replicated)?
