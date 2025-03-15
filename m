From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfprint-tod: fix build failure
Date: Sat, 15 Mar 2025 20:16:09 +0000
Message-ID: <389711.c2726981225@nixpkgs.nixlore.dev>
In-Reply-To: <389711@nixpkgs.nixlore.dev>
References: <389711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389711#issuecomment-2726981225
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a PR a few days ago to fix this: https://github.com/NixOS/nixpkgs/pull/388905

It updates `libfprint-tod` to the latest version, which seems better than fixing a four-year-old version of upstream, which also affected by at least one CVE: https://nvd.nist.gov/vuln/detail/cve-2024-37408
