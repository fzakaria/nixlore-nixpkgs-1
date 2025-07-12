From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebrowser: 2.32.0 -> 2.36.0
Date: Sat, 12 Jul 2025 14:02:12 +0000
Message-ID: <422073.c3065548125@nixpkgs.nixlore.dev>
In-Reply-To: <422073@nixpkgs.nixlore.dev>
References: <422073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422073#issuecomment-3065548125
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-52902, CVE-2025-52995, CVE-2025-52900, CVE-2025-52997, CVE-2025-52996, CVE-2025-52901.

CVE-2025-52904 and CVE-2025-52903 are not yet fixed upstream which appears to make possible to bypass some of protection based on allowlisting. This package should probably be tagged with `knownVulnerabilites` until upstream mitigates the issue or make the set of related features opt-in.
