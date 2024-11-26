From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Tue, 26 Nov 2024 18:30:03 +0000
Message-ID: <341598.r2462373162@nixpkgs.nixlore.dev>
In-Reply-To: <341598@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#pullrequestreview-2462373162
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Most of the written text should be proofread ­— I've found numerous capitalization issues/inconsistencies (e.g. dns instead of DNS, doh instead of DoH, etc.) as well as some sentences that just don't make that much sense.

I personally also think the options are perhaps modelled a *bit* too much in detail ­and prone to diverging with upstream. In my personal opinion we should only offer options if they are a) stable and b1) referred to in Nix code or b2) not already documented by upstream.
