From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wealthfolio: 1.1.2 -> 1.1.3
Date: Mon, 02 Jun 2025 07:42:37 +0000
Message-ID: <412026.c2929252288@nixpkgs.nixlore.dev>
In-Reply-To: <412026@nixpkgs.nixlore.dev>
References: <412026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412026#issuecomment-2929252288
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for catching the build failure. Unfortunately, I can currently only test on `x86_64-linux`. The version on master builds successfully on `aarch64-linux` according to [hydra](https://hydra.nixos.org/build/298340182), so it's unclear why this update fails to build.
