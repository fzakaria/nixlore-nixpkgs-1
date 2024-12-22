From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] color-scheme-generator: init at 0.9.2.1
Date: Sun, 22 Dec 2024 17:04:42 +0000
Message-ID: <367239.c2558520827@nixpkgs.nixlore.dev>
In-Reply-To: <367239@nixpkgs.nixlore.dev>
References: <367239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367239#issuecomment-2558520827
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > BTW as you are the upstream, can you add a test to check if stuff is alright?
> > An example image that generates a specific palette, something like that.
> 
> Could you show me documentation how that is accomplished in a rust nixpkg. I'm new to publishing packages.

Rust tests. The same way one would write any test for rust. The builder runs `cargo test` on checkPhase so you would not need to worry about it. I'm not against merging without that but it's an improvement.
