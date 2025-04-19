From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cross git
Date: Sat, 19 Apr 2025 05:11:42 +0000
Message-ID: <396701.c2816542118@nixpkgs.nixlore.dev>
In-Reply-To: <396701@nixpkgs.nixlore.dev>
References: <396701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396701#issuecomment-2816542118
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alternate fix, which preserves docs: <https://github.com/NixOS/nixpkgs/pull/399955>. only tested default cross and default native -- not native _without_ perlSupport
