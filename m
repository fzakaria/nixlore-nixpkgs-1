From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Thu, 23 Jan 2025 19:21:15 +0000
Message-ID: <370750.c2610828922@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2610828922
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat the failure in clang-wrapper you posted here https://github.com/NixOS/nixpkgs/pull/376043#issuecomment-2609535775 is similar to the failure posted here https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2610787066; I'm going to make a PR to disable it for the wrapper to triage.
