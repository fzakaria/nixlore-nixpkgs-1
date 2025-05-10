From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc: missing standard library documentation
Date: Sat, 10 May 2025 15:38:06 +0000
Message-ID: <405914.c2868974821@nixpkgs.nixlore.dev>
In-Reply-To: <405914@nixpkgs.nixlore.dev>
References: <405914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405914#issuecomment-2868974821
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting — I can confirm that the std docs have disappeared (probably due to 1.85.0) update, but it also looks all the Rust documentation is being installed into an odd location — it should be share/doc/rust, not share/doc/docs.
