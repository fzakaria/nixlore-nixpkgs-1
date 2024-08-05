From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] python311Packages.html-sanitizer: add patch for CVE-2024-34078
Date: Mon, 05 Aug 2024 18:26:29 +0000
Message-ID: <329231.r2219620912@nixpkgs.nixlore.dev>
In-Reply-To: <329231@nixpkgs.nixlore.dev>
References: <329231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329231#pullrequestreview-2219620912
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks good and the test added by the upstream patch succeeds.

Result of `nixpkgs-review pr 329231` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- python311Packages.html-sanitizer
- python311Packages.html-sanitizer.dist
- python312Packages.html-sanitizer
- python312Packages.html-sanitizer.dist

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
