From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: poetry with python 3.8 `sphinx-7.2.6 not supported for interpreter python3.8`
Date: Sun, 07 Jan 2024 00:58:34 +0000
Message-ID: <268731.c1879900057@nixpkgs.nixlore.dev>
In-Reply-To: <268731@nixpkgs.nixlore.dev>
References: <268731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268731#issuecomment-1879900057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PS: I use custom derivation without this change #250398

That would indeed work but since python 3.8 is EOL, we don't plan to maintain packages for it as it is just to much work for not that much benefit.
