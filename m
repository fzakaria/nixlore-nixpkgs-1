From: "splack" <splack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rsync segfaults with `*** buffer overflow detected ***: terminated `
Date: Fri, 03 Nov 2023 23:44:39 +0000
Message-ID: <265014.c1793245597@nixpkgs.nixlore.dev>
In-Reply-To: <265014@nixpkgs.nixlore.dev>
References: <265014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265014#issuecomment-1793245597
X-GitHub-Login: splack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pinpox I made a flake to demonstrate the workaround. https://git.lanvise.com/lanvise/rsync

Your snippet looks like it should work. Maybe reduce it to a simple flake to fix the inputs?
