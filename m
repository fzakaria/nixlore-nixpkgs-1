From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable MS-compatible secure boot with OVMF
Date: Sat, 02 Mar 2024 22:27:18 +0000
Message-ID: <284874.c1974925228@nixpkgs.nixlore.dev>
In-Reply-To: <284874@nixpkgs.nixlore.dev>
References: <284874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284874#issuecomment-1974925228
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maintainer of `systemd-boot` here. I'm surprised to find out that this PR adds a new test the the `systemd-boot` tests, but I was never pinged for review, and this test doesn't specify maintainers. I am not planing to maintain tests that are getting merged without my approval, so I will revert at least this part of the PR.
