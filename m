From: "zalphoid" <zalphoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plex: access to media libraries not working anymore
Date: Fri, 26 Jul 2024 05:24:06 +0000
Message-ID: <313879.c2251997600@nixpkgs.nixlore.dev>
In-Reply-To: <313879@nixpkgs.nixlore.dev>
References: <313879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313879#issuecomment-2251997600
X-GitHub-Login: zalphoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed with @sjau and have also been running Plex on NixOS for years and just came across this issue. I also feel like this change kinda makes setting the user for the service pointless. I assume most people are setting the user to their own user so that plex can access media in their home directory.

It might be best to just expose PretectHome as an option so users can see that it is there and set it if they need it. This way the issue is also "documented" by that option having a description.
