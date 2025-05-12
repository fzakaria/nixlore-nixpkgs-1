From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] init multiple yuzu forks
Date: Mon, 12 May 2025 12:16:39 +0000
Message-ID: <403752.r2833005514@nixpkgs.nixlore.dev>
In-Reply-To: <403752@nixpkgs.nixlore.dev>
References: <403752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403752#pullrequestreview-2833005514
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Considering how nintendo has been on a [Yuzu DMCA takedown spree of at times 8k+ repos](https://github.com/github/dmca/blob/master/2024/04/2024-04-29-nintendo.md) with [followups](https://gbatemp.net/threads/nintendo-takes-down-yuzu-based-emulators-including-suyu-sudachi-torzu-uzuy-and-nuzu.658222/), targeting even [unrelated emulators](https://gbatemp.net/threads/nintendo-issues-dmca-takedown-notices-to-ryujinx-forks-on-github.667947/), and even [simple frontends](https://x.com/provenanceapp/status/1785776471174176898), I don't believe yuzu is a good idea to package and distribute in nixpkgs. This is a liability we simply don't want, at least until at least there have been a long-lived steadily-developed fork/rewrite that has survived both publicity and the soon-to-be launch of the switch 2.

I'll mark it as "Request changes" to to hinder merging

I think a flake is a better tool for the job. ;)
