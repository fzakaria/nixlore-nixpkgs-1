From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] intel-compute-runtime-legacy1: init at 24.35.30872.32
Date: Sat, 25 Jan 2025 16:49:11 +0000
Message-ID: <369403.c2614027504@nixpkgs.nixlore.dev>
In-Reply-To: <369403@nixpkgs.nixlore.dev>
References: <369403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369403#issuecomment-2614027504
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I missed this PR, but is it possible to have some kind of a note, even if very belated, about this in 24.11 release notes or similar? Perhaps the [manual](https://nixos.org/manual/nixos/unstable/#sec-gpu-accel-opencl-intel) also needs updating, it currently still recommends `intel-compute-runtime` for "Gen8 and later".

Just so that people with "legacy" hardware have something to refer to besides https://github.com/NixOS/nixpkgs/issues/356535 .
