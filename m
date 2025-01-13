From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Mon, 13 Jan 2025 12:12:54 +0000
Message-ID: <368739.c2586944038@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2586944038
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/tmp` is where Nix builds go, and also in my case some temporary downloads which might be pretty large. You probably don't want 40GiB `/tmp` like mine… 

PostgreSQL data lives in `/var/db`. I have 10 MiB or so currently used in `/var/`. But maybe NixOS  puts a bit more stuff there, oh, and also `/var/log` will be large (not sure how large, as NixOS uses `journald` and I don't)
