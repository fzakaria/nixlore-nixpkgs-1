From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: only use zerocallusedregs on gcc11+ x86, aarch64
Date: Tue, 04 Feb 2025 06:42:20 +0000
Message-ID: <377690.r2591869520@nixpkgs.nixlore.dev>
In-Reply-To: <377690@nixpkgs.nixlore.dev>
References: <377690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377690#pullrequestreview-2591869520
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not restricting it when it was originally introduced in https://github.com/NixOS/nixpkgs/pull/274089 was probably an oversight.
