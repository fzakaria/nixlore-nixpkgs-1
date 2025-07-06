From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocdbgapi
Date: Sun, 06 Jul 2025 18:07:34 +0000
Message-ID: <421822.c3042316950@nixpkgs.nixlore.dev>
In-Reply-To: <421822@nixpkgs.nixlore.dev>
References: <421822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421822#issuecomment-3042316950
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried reverting `doxygen` to 1.12.0 and 1.13.2, neither worked. I suspect it may be a latex problem.
