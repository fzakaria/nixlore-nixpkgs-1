From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: manifold
Date: Wed, 18 Jun 2025 14:38:21 +0000
Message-ID: <417728.c2984488877@nixpkgs.nixlore.dev>
In-Reply-To: <417728@nixpkgs.nixlore.dev>
References: <417728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417728#issuecomment-2984488877
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah and https://github.com/NixOS/nixpkgs/pull/402480 should address this build failure. We will probably disable/change the test downstream as well, as different versions of clipper2 behaves differently.
