From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cockroachdb relicense 23.1 series
Date: Sat, 17 Aug 2024 00:57:51 +0000
Message-ID: <335274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335274
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Cockroachdb releases 23.1 and newer will stop using BSL and instead use the proprietary CockroachDB licenses. Please update `meta.licenses` to reflect that.

> With the introduction of version 24.3 in November, we are retiring our Core offering and introducing a new Enterprise licensing structure for self-hosted users, also applied to new patch releases of versions 23.1 and later. This new structure will provide all users with the robust database capabilities found previously only in the self-hosted Enterprise license. CockroachDB will remain entirely source code available. Note that there will be no change for customers of our cloud platform.

https://www.cockroachlabs.com/blog/enterprise-license-announcement/

## Maintainers

@rushmorem @thoughtpolice @neosimsim

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335274
