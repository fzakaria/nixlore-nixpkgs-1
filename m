From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: `proton` (built from source)
Date: Sun, 24 May 2026 00:02:01 +0000
Message-ID: <409340.c4526863774@nixpkgs.nixlore.dev>
In-Reply-To: <409340@nixpkgs.nixlore.dev>
References: <409340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409340#issuecomment-4526863774
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proton is made to run inside Steam Runtime or UMU’s bubblewrap, if you want to build and run it against NixOS’ libraries, without a runtime and game ID, then what you actually want is a Wine with patches.
