From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] erlang: limited upkeep
Date: Tue, 04 Jun 2024 23:26:25 +0000
Message-ID: <317311.c2148572124@nixpkgs.nixlore.dev>
In-Reply-To: <317311@nixpkgs.nixlore.dev>
References: <317311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317311#issuecomment-2148572124
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg build rabbitmq-server elixir
> 
> > By the way, the failure for pkgs/by-name/check
> > ```
> > error: attribute 'erlang_27_javac' missing
> >        at /home/runner/work/nixpkgs/nixpkgs/pkgs/top-level/beam-packages.nix:27:20:
> >            26|     erlang_odbc = self.interpreters."${self.latestVersion}_odbc";
> >            27|     erlang_javac = self.interpreters."${self.latestVersion}_javac";
> >              |                    ^
> >            28|     erlang_odbc_javac = self.interpreters."${self.latestVersion}_odbc_javac";
> >        Did you mean one of erlang_24_javac, erlang_25_javac or erlang_26_javac?
> > - Nix evaluation failed for some package in `pkgs/by-name`, see error above
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > So we need to add in the `_javac` and `_odbc` and `_javac_obdc` versions for `erlang_27`. Lame.
> 
> Let's remove it all.

Love that.
