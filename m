From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naja: 0.1.16 -> 0.1.24
Date: Fri, 18 Jul 2025 07:42:34 +0000
Message-ID: <423638.r3032386283@nixpkgs.nixlore.dev>
In-Reply-To: <423638@nixpkgs.nixlore.dev>
References: <423638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423638#pullrequestreview-3032386283
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`x86_64-darwin` only builds with the sandbox disabled, but `aarch64-darwin` is fine with it on (see my [previous review](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/16363569520)). This should be fine since the sandbox is disabled by default on non-Linux platforms.

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
