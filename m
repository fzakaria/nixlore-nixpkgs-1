From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us on nix-os unstable won't launch and maxes out system memory usage
Date: Tue, 07 Jan 2025 07:53:17 +0000
Message-ID: <371488.c2574606325@nixpkgs.nixlore.dev>
In-Reply-To: <371488@nixpkgs.nixlore.dev>
References: <371488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371488#issuecomment-2574606325
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not on my system, including 24.11. I have the exact same behavior, including the logs like the one in #329389. Hence, my assumption that they are the same issue. In particular, this issue seems to be happening in systems without PulseAudio running.
