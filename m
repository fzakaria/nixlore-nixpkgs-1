From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: Multiple python versions collision
Date: Sat, 05 Jul 2025 11:27:58 +0000
Message-ID: <369997.c3038801090@nixpkgs.nixlore.dev>
In-Reply-To: <369997@nixpkgs.nixlore.dev>
References: <369997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369997#issuecomment-3038801090
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is various workarounds, like `prio` and dev shells. Is there any good reason why this is still open? It doesn't seem particularly actionable. Multiple pythons with the same priority will just inherently always break, and removing the `python3` symlink pointing to the more specifically named interpreter breaks a bunch of stuff (like all shebangs pointing to `python3`).
