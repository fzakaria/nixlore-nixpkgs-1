From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud installation is broken after update to latest unstable
Date: Fri, 15 Mar 2024 12:07:06 +0000
Message-ID: <294588.c1999522488@nixpkgs.nixlore.dev>
In-Reply-To: <294588@nixpkgs.nixlore.dev>
References: <294588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294588#issuecomment-1999522488
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this still a bug though? Maybe there should be a warning in the docs about it?

@arsfeld so I haven't thought much about the why so far, I was happy that we found the cause in the first place :) 
Which means I'm not sure if allowing that could become a problem under certain circumstances. However, if that's not the case, then we have a bug in systemd-tmpfiles I think.

Anyways, I agree about documenting that in the Nextcloud section of the NixOS manual. Are you interested in doing that? :sweat_smile: 
I'd happily review, merge and backport.
