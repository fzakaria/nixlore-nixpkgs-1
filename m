From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antares: 0.7.29 -> 0.7.35
Date: Sat, 10 May 2025 03:11:54 +0000
Message-ID: <405372.r2830136971@nixpkgs.nixlore.dev>
In-Reply-To: <405372@nixpkgs.nixlore.dev>
References: <405372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405372#pullrequestreview-2830136971
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think it is best to de-vendor this huge lock file patch.
My suggestion would be to make a PR to antares for the same and
use `https://github.com/antares-sql/antares/pull/<prno>.patch?full_index=1` and `fetchpatch2`
