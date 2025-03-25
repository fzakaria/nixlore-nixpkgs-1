From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us can't find xdg-desktop-portal
Date: Tue, 25 Mar 2025 15:59:55 +0000
Message-ID: <359533.c2751759395@nixpkgs.nixlore.dev>
In-Reply-To: <359533@nixpkgs.nixlore.dev>
References: <359533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2751759395
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI I have a private support open ticket with my $work credentials and, after providing logs and lengthy explanations of the issue on NixOS, they mentioned they managed to find the issue and it should be fixed on version 6.4.5, which will be released on April 13.

That sounds cool! So I guess the solution is to wait for the next version as of now. I'll add it to my calendar and I'll try to make that update happen if someone else won't be faster than me. I guess that no one wants to wrap it in FHS just for a fix to come in an update.

Until then it's the `systemd.tmpfiles` for me as I don't want to clean up the files/folders after I don't need it anymore.
