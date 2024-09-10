From: "cryptoluks" <cryptoluks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Burpsuite integrated browser doesn't work (unstable channel, version 2024.6.6)
Date: Tue, 10 Sep 2024 08:23:53 +0000
Message-ID: <338013.c2339996309@nixpkgs.nixlore.dev>
In-Reply-To: <338013@nixpkgs.nixlore.dev>
References: <338013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338013#issuecomment-2339996309
X-GitHub-Login: cryptoluks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @l3g0l4s-exe,

For me adding `mesa`  to `targetPkgs` fixed the browser issue, see my PR https://github.com/NixOS/nixpkgs/pull/340953.

Cheers
