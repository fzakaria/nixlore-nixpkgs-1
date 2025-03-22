From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-spice: 0.10.0 -> 0.12.0
Date: Sat, 22 Mar 2025 14:48:14 +0000
Message-ID: <387765.r2708060116@nixpkgs.nixlore.dev>
In-Reply-To: <387765@nixpkgs.nixlore.dev>
References: <387765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387765#pullrequestreview-2708060116
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you!

The current 0.10.0 version in nixpkgs fails to pass checks on build (due to `git` having updated since it was originally merged), and this update fixes it (at least on x86 linux)

I think it's worth merging this to fix that

Reviewed-by: euank <euank@users.noreply.github.com>
