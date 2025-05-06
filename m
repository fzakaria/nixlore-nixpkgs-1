From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: more accurate pandoc availability check
Date: Tue, 06 May 2025 10:40:47 +0000
Message-ID: <404599.c2854094450@nixpkgs.nixlore.dev>
In-Reply-To: <404599@nixpkgs.nixlore.dev>
References: <404599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404599#issuecomment-2854094450
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is indeed the correct way to do it, though I wonder whether we should expose this as a purpose built function from `ghc.passthru` so this snippet doesn't need to be duplicated everywhere?
