From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pymc: 5.17.0 -> 5.18.0
Date: Mon, 04 Nov 2024 12:24:30 +0000
Message-ID: <353615.c2454581833@nixpkgs.nixlore.dev>
In-Reply-To: <353615@nixpkgs.nixlore.dev>
References: <353615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353615#issuecomment-2454581833
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bump itself LGTM

Technically this is a breaking change w.r.t. the stable branch-off, as it drops a 1-year deprecated method which I [still see is used on github by various repos](https://github.com/search?type=code&q=assert_negative_support). The impact is minor however thus I will not block merging this
