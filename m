From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-23.11] AdaCore 24 updates
Date: Wed, 22 Nov 2023 16:28:32 +0000
Message-ID: <269234.c1823093949@nixpkgs.nixlore.dev>
In-Reply-To: <269234@nixpkgs.nixlore.dev>
References: <269234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269234#issuecomment-1823093949
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that these updates on the Ada side are basically non-breaking despite the major version increase, so I think this is not risky to backport and makes backporting potential bug fixes easy. Changelog entry seems unnecessary as well.
