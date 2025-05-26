From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: split tag into compare and reviews jobs
Date: Mon, 26 May 2025 17:05:21 +0000
Message-ID: <411160.c2910284635@nixpkgs.nixlore.dev>
In-Reply-To: <411160@nixpkgs.nixlore.dev>
References: <411160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411160#issuecomment-2910284635
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And one data point of how many eval runs we're going to save with this. Looking at the [data for April](https://github.com/NixOS/nixpkgs/actions/metrics/usage?dateRangeType=DATE_RANGE_TYPE_PREVIOUS_MONTH), we had 22k+ runs of codeowners and 21k+ runs of nix-format. The two only differ by the additional `ready_for_review` event. So that's 1-2k eval runs with ~24 CI minutes on average. That's about 4-8%. Not crazy much, but still good.
