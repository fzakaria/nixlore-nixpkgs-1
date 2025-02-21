From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] garmindb: init at 3.6.3
Date: Fri, 21 Feb 2025 16:25:49 +0000
Message-ID: <383553.c2675000818@nixpkgs.nixlore.dev>
In-Reply-To: <383553@nixpkgs.nixlore.dev>
References: <383553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383553#issuecomment-2675000818
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > For which package? The libraries do not have them.
> > 
> > 
> > https://github.com/tcgoetz/GarminDB/tree/master/test https://github.com/tcgoetz/Tcx/tree/master/test https://github.com/tcgoetz/Fit/tree/master/test https://github.com/tcgoetz/utilities/tree/master/test
> 
> There doesn't seem to be a pytest module for them so I don't really know how to run them (or if it would even be worth it).

Just try to add `nativeCheckInputs = [ pytestCheckHook ];`.
