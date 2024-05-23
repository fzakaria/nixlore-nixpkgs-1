From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frr: 9.1 -> 10.0
Date: Thu, 23 May 2024 10:20:26 +0000
Message-ID: <304232.c2126747514@nixpkgs.nixlore.dev>
In-Reply-To: <304232@nixpkgs.nixlore.dev>
References: <304232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304232#issuecomment-2126747514
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thillux What's the plan to address the security issues in 23.11?

The plan is to address the security issues in 23.11 and unstable/24.05 when they have landed upstream. See e.g. https://github.com/FRRouting/frr/pull/15674 which is an unmerged fix for [CVE-2024-31951](https://nvd.nist.gov/vuln/detail/CVE-2024-31951).
