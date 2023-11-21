From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.imageio: 2.32.0 -> 2.33.0
Date: Tue, 21 Nov 2023 13:33:32 +0000
Message-ID: <268651.c1820936094@nixpkgs.nixlore.dev>
In-Reply-To: <268651@nixpkgs.nixlore.dev>
References: <268651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268651#issuecomment-1820936094
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tests/test_pyav.py ...Fatal Python error: Segmentation fault

That's the pyav integration tests in imageio. But pyav seems to also crash on nixpkgs/trunk on hydra, but it doesn't here.
