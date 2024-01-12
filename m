From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo-rs: sudo must be owned by uid 0 and have the setuid bit set
Date: Fri, 12 Jan 2024 11:24:41 +0000
Message-ID: <280281.c1888920026@nixpkgs.nixlore.dev>
In-Reply-To: <280281@nixpkgs.nixlore.dev>
References: <280281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280281#issuecomment-1888920026
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tried with no luck

Ok. check you don't have `sudo` in your packages, and check that you don't have any other references to `sudo` in your config. If that doesn't work hopefully someone else can chime in.
