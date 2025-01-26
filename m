From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] extempore: init v0.8.9
Date: Sun, 26 Jan 2025 22:25:07 +0000
Message-ID: <373998.c2614615281@nixpkgs.nixlore.dev>
In-Reply-To: <373998@nixpkgs.nixlore.dev>
References: <373998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373998#issuecomment-2614615281
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

extempore

- had its last release in 2021 and barely any development activity since then.
- relies on an ancient version of LLVM *and* even needs patches on top of that.

From this I conclude that extempore is too big a maintenance liability to add it to nixpkgs now. Extempore is a cool project, but with an inactive upstream like that we'd practically be committing to maintaining a complex project ourselves.

Packaging for extempore better fits in something like the NUR, in my opinion.
