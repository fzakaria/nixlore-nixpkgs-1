From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: 1.23.6 -> 1.23.11
Date: Mon, 25 Mar 2024 18:20:13 +0000
Message-ID: <274882.c2018631290@nixpkgs.nixlore.dev>
In-Reply-To: <274882@nixpkgs.nixlore.dev>
References: <274882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274882#issuecomment-2018631290
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After https://github.com/NixOS/nixpkgs/commit/24f334c16373a286a572dc089461efdf94ebb4c7 got to master (from https://github.com/NixOS/nixpkgs/pull/294305), I think we know need to update mupdf because currently pymupdf is broken.

This didn't work, bumping both `mupdf` and `pymupdf` for the latest versions to see if this fixes the issue: https://github.com/NixOS/nixpkgs/pull/298978,=.
