From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] turbo: 1.13.2 -> 2.0.11; modernize; adopt
Date: Fri, 02 Aug 2024 07:46:59 +0000
Message-ID: <328295.c2264780494@nixpkgs.nixlore.dev>
In-Reply-To: <328295@nixpkgs.nixlore.dev>
References: <328295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328295#issuecomment-2264780494
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this just me or are Vercel moving the tag?

This doesn't seem to be the case. Fetching the source on Linux again works as expected on my end, and it appears to happen in these [ofborg](https://logs.ofborg.org/?key=nixos/nixpkgs.328295&attempt_id=4019d092-6cea-4bc0-85d4-162df17c244b) [runs](https://logs.ofborg.org/?key=nixos/nixpkgs.328295&attempt_id=3f54acb5-3a3c-4407-bf3d-d90e4a8ed68e). Maybe there's some non-determinism on MacOS that causes the output to differ...? I'm really at a loss here
