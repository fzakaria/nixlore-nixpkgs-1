From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39.doc: fix build with sphinx >= 5.3.0
Date: Fri, 15 Mar 2024 18:47:02 +0000
Message-ID: <296225.rc1526697540@nixpkgs.nixlore.dev>
In-Reply-To: <296225.patch.b51c572c62c2@nixpkgs.nixlore.dev>
References: <296225@nixpkgs.nixlore.dev> <296225.patch.b51c572c62c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296225#discussion_r1526697540
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix

Not too familiar with this area of nixpkgs, so I just went with the easiest approach.

Is it alright to patch the doc source and not the main package?
