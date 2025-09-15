From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mupdf: 1.26.1 -> 1.26.8
Date: Mon, 15 Sep 2025 23:24:37 +0000
Message-ID: <418118.c3294306424@nixpkgs.nixlore.dev>
In-Reply-To: <418118@nixpkgs.nixlore.dev>
References: <418118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418118#issuecomment-3294306424
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pymupdf also needed a bump to fix a test with the new mupdf version. Another test in the new pymupdf version needed to be disabled because it was downloading test assets.
