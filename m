From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Detangle Python `krb5` dependency mess
Date: Thu, 08 Aug 2024 15:10:02 +0000
Message-ID: <333058.c2276068109@nixpkgs.nixlore.dev>
In-Reply-To: <333058@nixpkgs.nixlore.dev>
References: <333058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333058#issuecomment-2276068109
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think we should only do this if upstream depends on pyspnego[kerberos] rather than each individual package.
> 
> The packages that I changed _do_ depend on `pyspnego[kerberos]` but, for some reason, their Nix dependencies were manually listing those specific dependencies instead of getting them from `pyspnego.optional-dependencies.kerberos`.

Great, then your change seems good. I just wanted to confirm.
