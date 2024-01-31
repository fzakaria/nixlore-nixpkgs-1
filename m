From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergerfs: 2.38.1 -> 2.39.0
Date: Wed, 31 Jan 2024 00:08:55 +0000
Message-ID: <284961.r1852646895@nixpkgs.nixlore.dev>
In-Reply-To: <284961@nixpkgs.nixlore.dev>
References: <284961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284961#pullrequestreview-1852646895
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm, maybe the package should have `mergerfs -v | grep ${version}` as smoke test. something similar is upstream also doing for testing: https://github.com/trapexit/mergerfs/blob/latest-release/.cirrus.yml#L512

`make tests` fails due to missing symbols, i have not investigated this any further

Reviewed-by: makefu <makefu@users.noreply.github.com>
