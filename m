From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.axisregistry: 0.4.5 -> 0.4.9
Date: Mon, 12 Feb 2024 23:05:10 +0000
Message-ID: <287235.r1876522632@nixpkgs.nixlore.dev>
In-Reply-To: <287235@nixpkgs.nixlore.dev>
References: <287235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287235#pullrequestreview-1876522632
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks some font name test cases in fontbakery, it might just need some fixes to the test data to account for whatever got fixed in axisregistry. I'll check upstream.
