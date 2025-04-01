From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2025-03-30
Date: Tue, 01 Apr 2025 08:33:03 +0000
Message-ID: <394722.c2768599208@nixpkgs.nixlore.dev>
In-Reply-To: <394722@nixpkgs.nixlore.dev>
References: <394722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394722#issuecomment-2768599208
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Ofborg succeeded](https://github.com/NixOS/nixpkgs/pull/394722/checks?check_run_id=39670036808), so I believe this can be merged.

@JohnRTitor I tried using [nixpkgs-review-gha](https://github.com/Defelo/nixpkgs-review-gha) to build this, but it [timed out](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/14159568409) after 6 hours. Granted, I forgot to tell it to just build the two kernel packages, but I was curious to see if it could build everything.

**PS:** You probably want to include [this commit](https://github.com/Defelo/nixpkgs-review-gha/commit/142a87eae22781d507f147748b3c2a8a5f62058c) in your fork for better security.
