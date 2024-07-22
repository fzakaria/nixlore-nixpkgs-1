From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.extruct: 0.16.0 -> 0.17.0
Date: Mon, 22 Jul 2024 09:23:49 +0000
Message-ID: <327291.c2242494967@nixpkgs.nixlore.dev>
In-Reply-To: <327291@nixpkgs.nixlore.dev>
References: <327291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327291#issuecomment-2242494967
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@litchipi does your update to `python-extruct` fix `mealie` on 3.11? If so, we can pin it to use `python311{,Packages}` ([like it was done for `tandoor-recipes`](https://github.com/NixOS/nixpkgs/pull/327142)) for now until upstream updates it to be compatible.
