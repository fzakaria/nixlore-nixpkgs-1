From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stripzip-rs: init at 0.0.2, canonicalize-jars-hook: use stripzip-rs, canonicalize-jar: remove
Date: Mon, 11 Mar 2024 15:15:08 +0000
Message-ID: <286805.c1988684675@nixpkgs.nixlore.dev>
In-Reply-To: <286805@nixpkgs.nixlore.dev>
References: <286805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286805#issuecomment-1988684675
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overall I really like this approach. Provided `stripzip-rs` is robust, this is a very easy way to improve determinism.

We could perhaps even move it into the nixpkgs tree, as that would help with transparency
