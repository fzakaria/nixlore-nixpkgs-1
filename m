From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cling possibly using outdated libraries
Date: Tue, 09 Jan 2024 01:57:28 +0000
Message-ID: <279428.c1882159910@nixpkgs.nixlore.dev>
In-Reply-To: <279428@nixpkgs.nixlore.dev>
References: <279428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279428#issuecomment-1882159910
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried overriding with GCC 13.2.0 and got the same result (plus a warning about a possible ABI mismatch).

Found this: https://github.com/clangd/clangd/issues/1079
