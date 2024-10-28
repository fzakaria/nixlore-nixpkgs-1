From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Mon, 28 Oct 2024 02:20:33 +0000
Message-ID: <347222.c2440393093@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2440393093
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > On another topic: why not repackage the binary provided by the github-project of zen browser instead of building the whole thing from scratch?
> 
> Because binaries are not as auditable, and now you're trusting those builds. Plus you can do more with a package that actually compiles it :p

i wish i could, but i can't get it to work lol. and my 'budget' for packages that take forever to build is tight. (though even once this is binary cached, no guarantees some other part of my system is going to impact my ability to use it)

> > On another topic: why not repackage the binary provided by the github-project of zen browser instead of building the whole thing from scratch?
> 
> I just put some MWE together and it seems to be running, but I haven't tested it much. It is available on [my flake repo](https://github.com/arunoruto/flake/blob/main/pkgs/zen-browser/package.nix?rgh-link-date=2024-10-28T01%3A05%3A01Z).

i tried this
`arunoruto.url = "github:arunoruto/flake";`
`arunoruto.packages.${system}.zen-browser`
but having some issue getting it to run
