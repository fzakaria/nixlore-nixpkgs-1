From: "jacobkoziej" <jacobkoziej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boring: init at 0.11.4
Date: Wed, 04 Jun 2025 01:15:43 +0000
Message-ID: <413480.c2937950411@nixpkgs.nixlore.dev>
In-Reply-To: <413480@nixpkgs.nixlore.dev>
References: <413480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413480#issuecomment-2937950411
X-GitHub-Login: jacobkoziej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright everyone, thank you for the feedback! Learned a bunch of new stuff today :D

@kachick I did try getting `versionCheckHook` to work, but `boring` expects `HOME` to be set and I couldn't manage to set `HOME` with `perVersionCheck`. Regardless, it looks like the [`nixpkgs` manual recommends using `testVersion` when `HOME` is required to be set](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook).
