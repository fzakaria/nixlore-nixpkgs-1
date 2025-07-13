From: "HritwikSinghal" <HritwikSinghal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebrowser: 2.32.0 -> 2.36.0
Date: Sun, 13 Jul 2025 11:13:14 +0000
Message-ID: <422073.c3066979160@nixpkgs.nixlore.dev>
In-Reply-To: <422073@nixpkgs.nixlore.dev>
References: <422073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422073#issuecomment-3066979160
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [CVE-2025-52904](https://github.com/advisories/GHSA-hc8f-m8g5-8362) and [CVE-2025-52903](https://github.com/advisories/GHSA-3q2w-42mv-cph4) are not yet fixed upstream which appears to make possible to bypass some of protection based on allowlisting. This package should probably be tagged with `knownVulnerabilites` until upstream mitigates the issue or make the set of related features opt-in.

They have disabled the command execution feature by default for all existing and new installations, its now always opt-in since v2.33.8 release. see https://github.com/filebrowser/filebrowser/issues/5199
