From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] nuclei: add patch for CVE-2024-40641
Date: Fri, 30 Aug 2024 21:06:08 +0000
Message-ID: <337225.r2273498593@nixpkgs.nixlore.dev>
In-Reply-To: <337225@nixpkgs.nixlore.dev>
References: <337225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337225#pullrequestreview-2273498593
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The patch looks OK and it fixes the POC provided in the official advisory (https://github.com/projectdiscovery/nuclei/security/advisories/GHSA-c3q9-c27p-cw9h).

Result of `nixpkgs-review pr 337225` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- nuclei

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
