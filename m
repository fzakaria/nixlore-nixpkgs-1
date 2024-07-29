From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] turbo: 1.13.2 -> 2.0.11; modernize; adopt
Date: Mon, 29 Jul 2024 09:04:52 +0000
Message-ID: <328295.c2255392844@nixpkgs.nixlore.dev>
In-Reply-To: <328295@nixpkgs.nixlore.dev>
References: <328295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328295#issuecomment-2255392844
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stdenv.hostPlatform.isElf` is the check you want here.

If upstream is moving tags (shame, shame, shame), please ask them to stop doing that and, as a workaround, use a git revision rather than a tag ref and add a comment why that's necessary.
