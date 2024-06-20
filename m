From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] ollama: remove rocblas override
Date: Thu, 20 Jun 2024 21:27:05 +0000
Message-ID: <321335.c2181590581@nixpkgs.nixlore.dev>
In-Reply-To: <321335@nixpkgs.nixlore.dev>
References: <321335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321335#issuecomment-2181590581
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Tungsten842 Weird :confused:, this doesn't seem to be picking up my GPU (an Radeon RX 7900 XTX). I have an older version of ollama pinned right now: https://gitlab.com/kira-bruneau/nixos-config/-/blob/4e8a874f73161d192b9b48aebe6f4b0191536ea2/flake.nix#L19, so I'll try building the version just before this PR to compare.
