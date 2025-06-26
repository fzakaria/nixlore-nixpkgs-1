From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: fix a 17 year old bug by using --with-mantype=doc
Date: Thu, 26 Jun 2025 00:29:30 +0000
Message-ID: <419785.c3006608030@nixpkgs.nixlore.dev>
In-Reply-To: <419785@nixpkgs.nixlore.dev>
References: <419785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419785#issuecomment-3006608030
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is likely over the edge because the CI does not evaluate nixos tests, which is hundreds of nixos system closures.
