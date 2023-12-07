From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell stack having build issue
Date: Thu, 07 Dec 2023 17:35:25 +0000
Message-ID: <271599.c1845794680@nixpkgs.nixlore.dev>
In-Reply-To: <271599@nixpkgs.nixlore.dev>
References: <271599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271599#issuecomment-1845794680
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that these two problems are in fact separated. The fix `use system: true` for stack works as expected. The problem with `hls` is because I didn't override the ghc version for the `haskell-language-server` package. My apologies.
