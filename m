From: "matthewpi" <matthewpi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Tue, 15 Oct 2024 20:54:43 +0000
Message-ID: <347222.c2415108833@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2415108833
X-GitHub-Login: matthewpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I limited the systems for this package to `x86_64-linux` for now until someone can spend some time getting proper supported added.  I don't use `aarch64-linux` for desktop either so I need to use `binfmt` to build it (which is quite slow) and I just don't have the time to debug it for a platform I won't use.
