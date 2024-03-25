From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: guest additions resize & clipboard fixes
Date: Mon, 25 Mar 2024 16:27:24 +0000
Message-ID: <290122.c2018406543@nixpkgs.nixlore.dev>
In-Reply-To: <290122@nixpkgs.nixlore.dev>
References: <290122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290122#issuecomment-2018406543
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @blitz Would be great if you could test seamless and draganddrop again. My current setup only lets me test clipboard and resize support
> 
> Seamless mode works, but drag and drop is broken in a weird way. There are some errors where I can't click on the details, because all VBox windows are not really responsive to mouse input anymore. _sigh_
> 
> But to avoid blocking the big useful change on these things, maybe we remove drag and drop for now and move on?

I will remove it again :)
