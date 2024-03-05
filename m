From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] monado: upstream missing tooling
Date: Tue, 05 Mar 2024 12:00:49 +0000
Message-ID: <293301.c1978601981@nixpkgs.nixlore.dev>
In-Reply-To: <293301@nixpkgs.nixlore.dev>
References: <293301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293301#issuecomment-1978601981
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this would fit in `passthru` but I am not sure if there is prior precedent to this.

I personally prefer to maintain my own out-of-tree flake for development purposes, if an upstream project is unwilling to include it in the repository.
