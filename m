From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goxlr-utility: 1.0.0 -> 1.1.1
Date: Tue, 09 Apr 2024 19:21:05 +0000
Message-ID: <302884.c2045906615@nixpkgs.nixlore.dev>
In-Reply-To: <302884@nixpkgs.nixlore.dev>
References: <302884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302884#issuecomment-2045906615
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that [wasn't good enough solution either](https://gist.github.com/GrahamcOfBorg/f950709afb79a018f9b9254e3cfde7b5)?

Both of these compiled fine locally but failed `ofborg-eval` step. Any other ideas?

edit: I guess the normal approach would be to just copy the Cargo.lock to nixpkgs and use that one even though the repository does already have a Cargo.lock.
