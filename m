From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lzma data corruption issues behind proxy
Date: Tue, 08 Oct 2024 20:19:55 +0000
Message-ID: <322341.c2400747474@nixpkgs.nixlore.dev>
In-Reply-To: <322341@nixpkgs.nixlore.dev>
References: <322341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322341#issuecomment-2400747474
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> doing a workaround doesn't count

There are cases where we do retries as workarounds to low-quality connections. A low-quality proxy is not _that_ different from any other kind of intermittent connection damage. And with signatures on hashes, retries do not compromise correctness, and we already know they improve success chance.

So, saying that workarounds do not count is not constructive here.
