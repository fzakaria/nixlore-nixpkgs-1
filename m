From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes when opened
Date: Tue, 19 Dec 2023 21:30:45 +0000
Message-ID: <275384.c1863499397@nixpkgs.nixlore.dev>
In-Reply-To: <275384@nixpkgs.nixlore.dev>
References: <275384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275384#issuecomment-1863499397
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, weird. Anyway, I think the initial problem is this here:
> 
> > src/steamexe/updateui_xwin.cpp (339) : Could not open connection to X
> > src/steamexe/updateui_xwin.cpp (339) : Could not open connection to X
> 
> I think the libxml error is just a result of Steam trying to run zenity due it not being able to open its window to show an error message. Should probably be fixed as well but it's not the main problem.

Are you using a Wayland-based desktop environmnent such as GNOME? Maybe Xwayland is missing in your setup.
