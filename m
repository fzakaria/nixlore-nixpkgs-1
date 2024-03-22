From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: lshw fails to build when withGUI = true is set
Date: Fri, 22 Mar 2024 19:49:25 +0000
Message-ID: <298054.c2015801117@nixpkgs.nixlore.dev>
In-Reply-To: <298054@nixpkgs.nixlore.dev>
References: <298054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298054#issuecomment-2015801117
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `lshw` fails to build when `withGUI = true` is set.
> > ```
> >     (pkgs.lshw.override {
> >       withGUI = true;
> >     })
> > ```
> 
> The above works fine for me. Which NixOS version are you running?

23.11

![Bildschirmfoto vom 2024-03-22 20-58-55](https://github.com/NixOS/nixpkgs/assets/4227548/b74963d7-891c-41dd-b74b-ca8e15160417)
