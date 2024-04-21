From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-mechanize (calibre dependency)
Date: Sun, 21 Apr 2024 00:50:02 +0000
Message-ID: <305577.c2067829027@nixpkgs.nixlore.dev>
In-Reply-To: <305577@nixpkgs.nixlore.dev>
References: <305577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305577#issuecomment-2067829027
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't double checked, but I believe https://github.com/NixOS/nixpkgs/pull/302385 may be the cause. This should be fixed by the 24.05 release.
