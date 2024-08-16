From: "kreutzi" <kreutzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus broker errors "ignoring duplicate name"
Date: Fri, 16 Aug 2024 15:14:43 +0000
Message-ID: <303078.c2293695571@nixpkgs.nixlore.dev>
In-Reply-To: <303078@nixpkgs.nixlore.dev>
References: <303078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303078#issuecomment-2293695571
X-GitHub-Login: kreutzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, those are just warnings. The old dbus just silently ignored it. Has anyone ask idea how we can work around this?

I came to the same conclusion dbus-broker seems more verbose than the old dbus-daemon.  

As @peterhoeg mentioned: 
> This issue predates the inclusion of plasma6

This is beyond my expertise, even after extensive debugging.  Perhaps we could involve some KDE developers?
