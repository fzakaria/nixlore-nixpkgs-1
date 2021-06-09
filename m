From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generate documentation for language specific libraries in nixpkgs manual
Date: Wed, 09 Jun 2021 17:09:22 +0000
Message-ID: <126375.c857877027@nixpkgs.nixlore.dev>
In-Reply-To: <126375@nixpkgs.nixlore.dev>
References: <126375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126375#issuecomment-857877027
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I remember. Since `haskell.lib` is mostly helpers for overriding the haskell package set, this approach makes less sense for us, but for Coq this seems a sensible way forward.
