From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.nbmake
Date: Sun, 05 Jan 2025 19:28:53 +0000
Message-ID: <369767.c2571727468@nixpkgs.nixlore.dev>
In-Reply-To: <369767@nixpkgs.nixlore.dev>
References: <369767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369767#issuecomment-2571727468
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue where the build hangs is fixed by https://github.com/NixOS/nixpkgs/pull/369950.

However in rare cases (~1 in 100) the build can still fail due to the aforementioned port issue. It affects all (or at least most) tests, and disabling them wouldn't be so good as they can be useful.

Keeping this issue open until that's resolved upstream.
