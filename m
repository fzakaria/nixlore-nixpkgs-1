From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelfUnstable: 0.18.0-unstable-2024-11-18 -> 0.18.0-unstable-2025-01-07
Date: Tue, 07 Jan 2025 20:32:51 +0000
Message-ID: <371776.c2576169707@nixpkgs.nixlore.dev>
In-Reply-To: <371776@nixpkgs.nixlore.dev>
References: <371776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371776#issuecomment-2576169707
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I've also checked the build failure - it's unrelated and fails on master as well:
```
error: the configured Python interpreter version (3.13) is newer than PyO3's maximum supported version (3.12)
```
