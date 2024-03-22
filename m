From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrteTextFile, writeShellApplication: take `passthru`
Date: Fri, 22 Mar 2024 00:07:14 +0000
Message-ID: <297877.r1953699291@nixpkgs.nixlore.dev>
In-Reply-To: <297877@nixpkgs.nixlore.dev>
References: <297877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297877#pullrequestreview-1953699291
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This can already be done by passing `derivationArgs.passthru = { … };`. I don't think adding more ways to do the same thing really benefits these functions.
