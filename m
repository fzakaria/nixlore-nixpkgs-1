From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Wed, 04 Dec 2024 22:29:08 +0000
Message-ID: <330457.r2480046269@nixpkgs.nixlore.dev>
In-Reply-To: <330457@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#pullrequestreview-2480046269
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of [my last comment](https://github.com/NixOS/nixpkgs/pull/330457#discussion_r1870360099), it still seems unclear whether the 2-pass approach is needed.

I think things would be a lot clearer with an actual threat model to address.  As I mentioned, the model in your BSc. thesis isn't the model of `pkgs.fetchgit`.
