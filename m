From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opnborg: init module
Date: Sun, 27 Oct 2024 12:33:46 +0000
Message-ID: <351630.c2439998196@nixpkgs.nixlore.dev>
In-Reply-To: <351630@nixpkgs.nixlore.dev>
References: <351630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351630#issuecomment-2439998196
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since you are also the upstream developer, you would most likely know best how to properly add a nice test for this module. @paepckehh would mind doing that?
> 
> It's by no means a hard requirement to get this merged, but would be cool nonetheles

Yes, big fan of unit tests - will pick up that point for my other packages as well!

In this special case the opnborg orchestrator needs a special (open source) firewall appliance (https://github.com/opnsense/) access (via api-key/secret)
to configure itself. 

Without counterpart it will just terminate directly.
