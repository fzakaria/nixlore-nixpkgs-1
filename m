From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Agree on a name for hardware.graphics
Date: Mon, 01 Jul 2024 21:10:42 +0000
Message-ID: <323675.c2201079322@nixpkgs.nixlore.dev>
In-Reply-To: <323675@nixpkgs.nixlore.dev>
References: <323675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323675#issuecomment-2201079322
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because it's annoyingly invasive to all the loaders

The NixOS options API change can happen independently from the loader implementation. We don't need to have all the functionality which the new API could provide us with from the get-go. Mapping the existing functionality onto it would be a perfectly reasonable first step IMHO.

> We can fix that on non-NixOS too, if we just load the drivers from normal locations like /usr.

I actually tried this a while back and this is not trivially possible as you still get glibc mismatches.
