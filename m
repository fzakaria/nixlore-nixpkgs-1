From: "h-banii" <h-banii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: fix MPRIS's DesktopEntry property
Date: Sun, 20 Apr 2025 18:40:20 +0000
Message-ID: <400277.c2817289030@nixpkgs.nixlore.dev>
In-Reply-To: <400277@nixpkgs.nixlore.dev>
References: <400277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400277#issuecomment-2817289030
X-GitHub-Login: h-banii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If by any chance that discussion lead to a fix, our custom patch can be removed?

Yes, if there's a naming agreement upstream, the patch can be removed.

> If that's true, then I would update the comment in the nix file mentioning the upstream issue.

Ops, sorry I was sleeping, it already got merged.

But if upstream decide to change it, they'll **have** to update MPRIS's DesktopEntry as well, so the patch will fail to be applied and the package won't build.

So, in a way, that also serves as a reminder to remove the patch.

<hr>

> And the desktop file name needs to match the window class resource 😅🤣

Yes... it's an absolute mess.
