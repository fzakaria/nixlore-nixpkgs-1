From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bulk-downloader-for-reddit: init at 2.6.2
Date: Thu, 06 Jun 2024 18:28:59 +0000
Message-ID: <315727.c2153147775@nixpkgs.nixlore.dev>
In-Reply-To: <315727@nixpkgs.nixlore.dev>
References: <315727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315727#issuecomment-2153147775
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird bug I found while I found while testing it. It wouldn't work unless I added Write permission to
`~/.config/bdfr/default_config.cfg` By default, it only had read permission.
After that I ran `bdfr download ./meh --subreddit nixOS -L 10` and worked just fine.
