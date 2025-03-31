From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright-driver: use upstream chromium build
Date: Mon, 31 Mar 2025 12:51:07 +0000
Message-ID: <383876.r2729162171@nixpkgs.nixlore.dev>
In-Reply-To: <383876@nixpkgs.nixlore.dev>
References: <383876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383876#pullrequestreview-2729162171
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In favor of this! Chromium was the only browser we supported for playwright for quite a while, until https://github.com/NixOS/nixpkgs/pull/298944 was merged. 

---

@kalekseev's suggestion of `playwright-browsers.withBrowsers` also makes sense to me, as the current mechanism could use a cleanup after so many iterations, but that doesn't need to happen in this PR IMO.
