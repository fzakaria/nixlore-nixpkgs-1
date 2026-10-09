From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta: warn about misinterpreted *Array variables
Date: Fri, 09 Oct 2026 13:01:07 +0000
Message-ID: <335110.c6081403719@nixpkgs.nixlore.dev>
In-Reply-To: <335110@nixpkgs.nixlore.dev>
References: <335110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335110#issuecomment-6081403719
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pytestFlagsArray` has been banned in 26.05 (https://github.com/NixOS/nixpkgs/pull/513772) and I'm trying to get rid of `unittestFlagsArray` (https://github.com/NixOS/nixpkgs/pull/572090) and `checkFlagsArray` (https://github.com/NixOS/nixpkgs/pull/572105) (on the nix side that is; some bash code still uses `checkFlagsArray`), so ideally there will not be much left for this PR to warn about.
