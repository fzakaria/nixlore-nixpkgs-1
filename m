From: "tcurdt" <tcurdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NixOS 23.11] Podman DNS resolution failure
Date: Wed, 24 Jan 2024 10:28:57 +0000
Message-ID: <272480.c1907845416@nixpkgs.nixlore.dev>
In-Reply-To: <272480@nixpkgs.nixlore.dev>
References: <272480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272480#issuecomment-1907845416
X-GitHub-Login: tcurdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the question for me is:
Why has my install `podman1` instead of `podman0`.
I didn't configure it that way. The problem should go away (for me) if it was `podman0`.
Can I change that? How?

I guess opening the fw could be done dynamically (via systemd? during startup?).
Really not a fan of that idea though.

If this needs to be configured it needs to be very prominent in the documentation.
