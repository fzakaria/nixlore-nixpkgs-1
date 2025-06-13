From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Enable v4l2 video decoder for hardware acceleratation on aarch64
Date: Fri, 13 Jun 2025 19:47:20 +0000
Message-ID: <380546.r2926090978@nixpkgs.nixlore.dev>
In-Reply-To: <380546@nixpkgs.nixlore.dev>
References: <380546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380546#pullrequestreview-2926090978
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, sorry for having to wait so long.
This was fairly far down my priority list, partly because I am not able to test this in a meaningful way and hardware acceleration in chromium on Linux continues to be a messy topic.

Either way, I finally found time for this, and I am fine with merging this now.

Please implement the suggestion below and rebase your PR onto the latest master, as we had quite some CI changes over the past few months since you opened this PR.

Thanks!
