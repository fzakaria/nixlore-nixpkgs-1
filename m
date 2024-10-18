From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuradio3_8: fix build
Date: Fri, 18 Oct 2024 10:19:23 +0000
Message-ID: <348477.r2377449381@nixpkgs.nixlore.dev>
In-Reply-To: <348477@nixpkgs.nixlore.dev>
References: <348477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348477#pullrequestreview-2377449381
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello and thanks for making an effort to fix this :). Due to the `qwt` passthru inherit, ofborg evaluation failed and I wasn't called for a review by ofborg. I will fix these issues in https://github.com/NixOS/nixpkgs/pull/349079 which already triggers a rebuild of gnuradio.
