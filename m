From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pdfminer-six: 20240706 -> 20250506
Date: Sun, 08 Jun 2025 21:40:00 +0000
Message-ID: <409226.c2954288434@nixpkgs.nixlore.dev>
In-Reply-To: <409226@nixpkgs.nixlore.dev>
References: <409226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409226#issuecomment-2954288434
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failures seem to stem from pinning tests in python312Packages.pdfplumber that fail due the numbers serializing with `.0` suffixes. I think it can be bumped or the tests disabled
