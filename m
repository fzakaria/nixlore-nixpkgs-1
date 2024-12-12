From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos-rebuild-ng: change copy closure logic when copying from_host -> to_host
Date: Thu, 12 Dec 2024 19:44:03 +0000
Message-ID: <364698.c2539870721@nixpkgs.nixlore.dev>
In-Reply-To: <364698@nixpkgs.nixlore.dev>
References: <364698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364698#issuecomment-2539870721
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @jlamur you may be interested to test. With the changes in this PR I think your use case should work (`--target-host == --build-host`).

CC @Scrumplex @r-vdp for review.
