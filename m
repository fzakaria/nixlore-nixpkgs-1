From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update `toPythonApplication` section according to RFC 140
Date: Thu, 04 Apr 2024 03:01:43 +0000
Message-ID: <294988.r1978535050@nixpkgs.nixlore.dev>
In-Reply-To: <294988@nixpkgs.nixlore.dev>
References: <294988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294988#pullrequestreview-1978535050
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Some minor suggestions here:
* We should probably avoid prone-to-irrelevance naming like "legacy method" and "new method", especially for document anchors, which are hard to change without breaking hyperlinks.
* Use example blocks to make the examples more discoverable and linkable.
