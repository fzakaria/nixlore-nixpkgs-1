From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oama: init at 0.14
Date: Tue, 20 Aug 2024 08:24:16 +0000
Message-ID: <335989.c2298269111@nixpkgs.nixlore.dev>
In-Reply-To: <335989@nixpkgs.nixlore.dev>
References: <335989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335989#issuecomment-2298269111
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code formatting needs to happen with `nixfmt` not `nixpkgsfmt`.
However for cabal2nix generated files I think we should figure out how to opt-out of filtering.
