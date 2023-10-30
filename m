From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.notmuch2: add missing runtime dependency cffi
Date: Mon, 30 Oct 2023 11:58:47 +0000
Message-ID: <263561.r1703917664@nixpkgs.nixlore.dev>
In-Reply-To: <263561@nixpkgs.nixlore.dev>
References: <263561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263561#pullrequestreview-1703917664
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

what if you run the tests in `installCheckPhase` instead ? let me know how you want to proceed I can merge this straightaway since it already improves the code and nixos release is closing in (and you can eventually ping me for a proper check if you wanna add one) or let this open until we have a proper check.

Reviewed-by: teto <teto@users.noreply.github.com>
