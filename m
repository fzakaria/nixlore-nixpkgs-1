From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Handling multiple versions of CUDA libraries in the same closure
Date: Sun, 15 Sep 2024 18:58:00 +0000
Message-ID: <341650.c2351746365@nixpkgs.nixlore.dev>
In-Reply-To: <341650@nixpkgs.nixlore.dev>
References: <341650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341650#issuecomment-2351746365
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You might find using the LD_AUDIT [interface](https://linux.die.net/man/7/rtld-audit) easier and more informative

Oh! We were thinking of parsing LD_DEBUG but you're making a good point! FWIW there are more examples of using LD_AUDIT, e.g. in `guix pack`, `flox`, and now https://github.com/cachix/devenv/issues/773#issuecomment-2239772997
