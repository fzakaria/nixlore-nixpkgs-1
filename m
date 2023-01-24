From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking pkg-config provides
Date: Tue, 24 Jan 2023 15:56:01 +0000
Message-ID: <295047.c1988801400@nixpkgs.nixlore.dev>
In-Reply-To: <295047@nixpkgs.nixlore.dev>
References: <295047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295047#issuecomment-1988801400
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 pinged me because of our work on Riff.sh. We looked at doing something similar back in September, but never took steps on it. Maybe this is useful info:

> # Investigate indexing pkg-config files
>
> go.mod allows listing pkg-config packages
> 
> cgo directives also allow listing pkg-config packages
> 
> It would be useful to be able to look up nix packages by pkg-config name.
> 
> We could probably generate an index mapping pkg-config package names to nixpkgs attr names from a nix-index database, and plonk that into the registry. See how feasible this is, how much data comes out, etc.

We were planning on doing it through something like nix-index instead of adding metadata preemptively to Nixpkgs. But I think either way could work.
