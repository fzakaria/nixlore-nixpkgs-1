From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qt: multiple fixes
Date: Thu, 19 Oct 2023 19:12:26 +0000
Message-ID: <262051.c1771564568@nixpkgs.nixlore.dev>
In-Reply-To: <262051@nixpkgs.nixlore.dev>
References: <262051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262051#issuecomment-1771564568
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This PR enables a bunch of new functionality:
> > 
> > ```
> > qt = {
> >   enable = true;
> >   platformName = "qt5ct";
> >   style = "kvantum";
> > }
> > ```
> 
> You mean `platformTheme`, right?

Yes 😅.
