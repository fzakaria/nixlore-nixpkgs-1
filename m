From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incomplete Firefly III update process
Date: Sat, 07 Dec 2024 10:16:50 +0000
Message-ID: <362597.c2525060855@nixpkgs.nixlore.dev>
In-Reply-To: <362597@nixpkgs.nixlore.dev>
References: <362597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362597#issuecomment-2525060855
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like Laravel's cache clearing should be very well-documented somewhere. I used the `artisan cache:clear` command but that didn't work, now it seems manually clearing it is also a pain. Can you try and see whether the command `php artisan optimize:clear` works for this case or not?
