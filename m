From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evcxr: 0.17.0 -> 0.19.0
Date: Sun, 27 Apr 2025 09:36:58 +0000
Message-ID: <402167.c2833354379@nixpkgs.nixlore.dev>
In-Reply-To: <402167@nixpkgs.nixlore.dev>
References: <402167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402167#issuecomment-2833354379
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot that I disabled tests when I first built this, but I can't figure out why [they're failing](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/14686132919/job/41214918146#step:7:1644). I tried to reproduce some of them in the REPL, but everything works normally.

I also tried building the project from source using my system's Rust (stable) and all tests pass (even with cargo-auditable) as long as I enter a shell with `mold` in it (I have mold installed on my system, but that fails with `unknown command line option`).
