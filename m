From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minivmac: init at 2024.06.08
Date: Sat, 21 Sep 2024 07:59:20 +0000
Message-ID: <343034.c2365051254@nixpkgs.nixlore.dev>
In-Reply-To: <343034@nixpkgs.nixlore.dev>
References: <343034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343034#issuecomment-2365051254
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a canonical upstream here? I know that the original maintainer Paul C. Pratt has been inactive of late, but it seems like the GitHub repository this one is forked from has features that this WASM‐oriented fork doesn’t, and vice versa. Is this fork widely used outside of Infinite Mac?
> 
> (I think it’s totally fine to package this regardless, but I’m just wondering if we should maybe append something to the name to make it clear that the provenance might not match what your expectation for “Mini vMac” is.)

The "what is upstream" question seems to be a bit more complicated. I'd be happy to use a suffix or prefix in pname or version to point it out more what we're using here. Any suggestions?
