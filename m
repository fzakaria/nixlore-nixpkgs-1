From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: documentation on aapt via `GRADLE_OPTS` is wrong/does not work
Date: Mon, 28 Apr 2025 13:26:05 +0000
Message-ID: <402297.c2835243475@nixpkgs.nixlore.dev>
In-Reply-To: <402297@nixpkgs.nixlore.dev>
References: <402297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402297#issuecomment-2835243475
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I always FHS wrap the builder in my Android sandboxes, and certainly think that approach is upstreamable. The "how to run bubblewrap in the sandbox and have it work in prod" hack is... well, sure something, and wild it works.

In my experience though, the AAPT2 override trick via GRADLE_OPTS works too... I'll check the exact details of how I managed to get it working over the next day. We use it in prod at $WORK both ways, so I'm pretty sure it works and I've dealt with both usecases before, including JARs that need a FHS in the sandbox to work properly.
