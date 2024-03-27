From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xgcc
Date: Wed, 27 Mar 2024 21:35:38 +0000
Message-ID: <299240.c2024032466@nixpkgs.nixlore.dev>
In-Reply-To: <299240@nixpkgs.nixlore.dev>
References: <299240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299240#issuecomment-2024032466
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you have enough RAM available when building it? It looks like the process might have been OOM killed.

It's almost certainly an OOM. The login nodes have very limited RAM; I'll try again in an interactive session later.

Nix should definitely handle OOM errors as a special case though, as they are one of the few cases that will always break reproducability!
