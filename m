From: "Goosetaf" <Goosetaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: init at 2025.1
Date: Fri, 04 Oct 2024 10:29:31 +0000
Message-ID: <303865.c2393382028@nixpkgs.nixlore.dev>
In-Reply-To: <303865@nixpkgs.nixlore.dev>
References: <303865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303865#issuecomment-2393382028
X-GitHub-Login: Goosetaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I actually tried to create my own version of this package, but using their provided AppImage instead, and that worked really well without any real issues. Maybe that would be a better approach, at least for Linux? Granted, it would be more difficult to make it work on Darwin.
> 
> You may use the AppImage version, if you want to, however, if possible, we should package things from source. Is there something that does not work for you with the source based package?

My main consideration was whether wrapping the AppImage or building from source would be the most effective in terms of maintenance, but ultimately it might be better to build directly from source to be compatible with more platforms. I will admit however, I have not tried this since the 8.8 init, for which I only recall the issues with right-click menus
