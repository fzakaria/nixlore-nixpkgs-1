From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Thu, 20 Mar 2025 09:50:09 +0000
Message-ID: <370750.c2739777939@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2739777939
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I should have checked the PR's changes.

Unfortunately the manual failed me here. If I encounter an error like ` ERROR: noBrokenSymlinks: ` my instinct is to search the manual for `noBrokenSymlinks`. But the manual doesn't contain this string.
Optimally the error message would be changed or the manual adapted.
