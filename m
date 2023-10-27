From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkosi: fix repart hardlink store leak into image
Date: Fri, 27 Oct 2023 10:31:52 +0000
Message-ID: <263741.c1782682087@nixpkgs.nixlore.dev>
In-Reply-To: <263741@nixpkgs.nixlore.dev>
References: <263741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263741#issuecomment-1782682087
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a second reproducibility fix: https://github.com/malt3/nixpkgs/commit/9ef2c8ddff172378496b118f709bfe81280a7e58

We should apply both.
