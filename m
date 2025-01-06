From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-24.11 iteration 2 - 2024-12-31
Date: Mon, 06 Jan 2025 16:10:29 +0000
Message-ID: <369690.c2573429452@nixpkgs.nixlore.dev>
In-Reply-To: <369690@nixpkgs.nixlore.dev>
References: <369690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369690#issuecomment-2573429452
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `llvm_*` tests time out on x86_64-darwin.  May retries have been attempted.  Roughly 22k jobs are broken by that.

  Resolved by adjusting how infra works.  big-parallel jobs now get more cores on *-darwin than before.
