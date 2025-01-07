From: "LucasFA" <LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qc71_laptop: unstable-2023-03-02 -> 0-unstable-2025-01-07
Date: Tue, 07 Jan 2025 14:15:04 +0000
Message-ID: <371586.c2575394583@nixpkgs.nixlore.dev>
In-Reply-To: <371586@nixpkgs.nixlore.dev>
References: <371586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371586#issuecomment-2575394583
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I had been forgetting to update the hashes in my system and so was inadvertedly using this patch, which I had written and I later thought stopped being necessary for some NixOS build-defaults related change, silly me.

I have now tested this to also work, loading the module in both kernels 6_6 and 6_12. The patch has also been sent upstream.
