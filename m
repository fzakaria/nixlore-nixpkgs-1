From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud28 notify_push requires restart
Date: Sat, 18 May 2024 23:23:46 +0000
Message-ID: <312633.c2119027952@nixpkgs.nixlore.dev>
In-Reply-To: <312633@nixpkgs.nixlore.dev>
References: <312633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312633#issuecomment-2119027952
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't have the program call sd_notify for that to work? I did not find something like that on the code base.
https://www.freedesktop.org/software/systemd/man/255/systemd.service.html#Type= here the notify section claims something like that.

Tho I fully agree that the socket is likely not a good idea when notify_push nukes the socket file.

Edit: NVM you mentioned a upstream pr for such a function , which I seem to have over read when reading my mail notification.
