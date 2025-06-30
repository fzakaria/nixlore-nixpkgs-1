From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_3: add knownVulnerabilities
Date: Mon, 30 Jun 2025 09:12:19 +0000
Message-ID: <420974.c3018393216@nixpkgs.nixlore.dev>
In-Reply-To: <420974@nixpkgs.nixlore.dev>
References: <420974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420974#issuecomment-3018393216
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais We are backporting the most critical patches here: https://github.com/tvlfyi/nix/pull/5

These are specifically the patches from Lix, not from C++ Nix. For the other CVEs we haven't decided what to do yet, in particular porting something like pasta or the other solutions to that problem doesn't look attractive until there's more real-world experience with them from the early adopters.
