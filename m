From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean4: 4.11.0 -> 4.12.0
Date: Fri, 20 Dec 2024 04:15:54 +0000
Message-ID: <354670.c2556253170@nixpkgs.nixlore.dev>
In-Reply-To: <354670@nixpkgs.nixlore.dev>
References: <354670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354670#issuecomment-2556253170
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've looked into it, and it seems indeed that the Lean compilation process embeds cadical directly into the produced binary, so there is no need to keep it around after that.

Thanks very much @jthulhu, I have moved `cadical` to `nativeBuildInputs`. Also, thanks @whowatchlist :)
