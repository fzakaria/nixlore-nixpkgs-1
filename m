From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Fri, 10 Jan 2025 02:04:03 +0000
Message-ID: <331011.r2541405494@nixpkgs.nixlore.dev>
In-Reply-To: <331011@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#pullrequestreview-2541405494
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Using the $TMPDIR variable (with a default to /tmp) instead of calling mktemp on each invokation of zig speeds up compilation (or even configure scripts) by an order of magnitude on my machine.
