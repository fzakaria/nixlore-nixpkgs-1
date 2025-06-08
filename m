From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlite: 3.48.0 -> 3.50.1
Date: Sun, 08 Jun 2025 19:21:00 +0000
Message-ID: <398702.c2954235295@nixpkgs.nixlore.dev>
In-Reply-To: <398702@nixpkgs.nixlore.dev>
References: <398702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398702#issuecomment-2954235295
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We now have a patch for one of the CVEs, so this will surely need to get rebased past that and revert the patch addition: #413983

the CVE was fixed for 24.11 only.

In addition it was started that just 24.11 is required, because 24.11 is the only nixpkgs release which is vulnerable. This assumption is wrong.

https://github.com/NixOS/nixpkgs/pull/413983#event-18005571186

https://nvd.nist.gov/vuln/detail/CVE-2025-29087

"Up to (excluding) 3.49.1"

-> nixpkgs 25.05 contains 3.48.0
