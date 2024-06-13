From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenTabletDriver user service is missing
Date: Thu, 13 Jun 2024 17:29:31 +0000
Message-ID: <318274.c2166397390@nixpkgs.nixlore.dev>
In-Reply-To: <318274@nixpkgs.nixlore.dev>
References: <318274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318274#issuecomment-2166397390
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Just tested, and it does indeed fix the issue. The thing is that one should not have to use the Home Manager module for it to work, but that is a different issue to be reported. Thanks for the help.
> 
> You don't need to use the Home-Manager module but in this case you need to manually trigger the `graphical-session.target` yourself. From the error you posted above, you probably need to create, e.g.: `hyprland.service` or target that depends on the `graphical-session.target` and trigger it at login.

Yes, and creating it is basically as easy as copying what is made in the Home Manager module, so I am simply going this route.
