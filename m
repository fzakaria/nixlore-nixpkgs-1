From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libheif: 1.19.7 -> 1.19.8, adopt orphan, CVE-2025-29482
Date: Thu, 15 May 2025 09:18:26 +0000
Message-ID: <405259.c2883139184@nixpkgs.nixlore.dev>
In-Reply-To: <405259@nixpkgs.nixlore.dev>
References: <405259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405259#issuecomment-2883139184
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [CVE-2025-29482](https://github.com/advisories/GHSA-43jx-m6w2-jq4p) should have been affected to libde265 instead. libde265 >= 1.0.5 is not impacted.

so thats why i had issues reproducing the vuln

> For 24.11, we still need a solution for [CVE-2025-43966](https://github.com/advisories/GHSA-7g9v-7vc7-pmrw) and [CVE-2025-43967](https://github.com/advisories/GHSA-c48q-x6xw-g5h8) but backporting the whole 1.19.x branch is likely to be a bit too disruptive for what seems to be relatively low risk issues.

As far as i can see, no majorly breaking changes were made. I will try the backport to 1.19.8
