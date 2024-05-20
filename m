From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nim lockfile generation fails: `SIGBUS: Illegal storage access`
Date: Mon, 20 May 2024 02:44:28 +0000
Message-ID: <308593.c2119566203@nixpkgs.nixlore.dev>
In-Reply-To: <308593@nixpkgs.nixlore.dev>
References: <308593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308593#issuecomment-2119566203
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm what @marcusramberg found.  Works on Linux (x86), not on Darwin (arm).
