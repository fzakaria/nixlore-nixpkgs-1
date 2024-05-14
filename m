From: "khaled" <khaled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: fails to start at aarch64-linux
Date: Tue, 14 May 2024 19:25:16 +0000
Message-ID: <295363.c2110988203@nixpkgs.nixlore.dev>
In-Reply-To: <295363@nixpkgs.nixlore.dev>
References: <295363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295363#issuecomment-2110988203
X-GitHub-Login: khaled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks @superherointj. I tried pasting in your config, including the `extraFlags`, and I still get the same errors mentioned in the bug description in my aarch64-linux VM...
> 
> As error is:
> 
> > nf_tables: Couldn't load match `mark'
> 
> Did you test disabling firewall?

yes, no luck :(

> > networking.firewall.enable = lib.mkForce false; # Not used, for test only.
> 
> Did you test using `iptables`?
> 
> > services.k3s.package = pkgs.iptables-legacy;

yes, no luck :( 

> Also, rebase nixpkgs to master. (nix flake update) Because it is old (2024-02-10) by now. (Current is: 2024-05-12)

tried this, no luck :(
