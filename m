From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: make boehmgc patch respect HAVE_PTHREAD_ATTR_GET_NP
Date: Mon, 17 Jun 2024 03:38:54 +0000
Message-ID: <317227.c2172115340@nixpkgs.nixlore.dev>
In-Reply-To: <317227@nixpkgs.nixlore.dev>
References: <317227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317227#issuecomment-2172115340
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it's a better version of https://github.com/nixos/nix/commit/c18911602eb4260d59acf8c17f1c3b4c7fcf7cee. Latest Nix doesn't need this patch (there is https://github.com/NixOS/nix/commit/7c2981fc559e93131c845164907cec6cae11ce48 instead) so there is nothing to upstream from this.
