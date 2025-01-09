From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam no longer starts due to dconf profile
Date: Thu, 09 Jan 2025 23:16:32 +0000
Message-ID: <372216.c2581428479@nixpkgs.nixlore.dev>
In-Reply-To: <372216@nixpkgs.nixlore.dev>
References: <372216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372216#issuecomment-2581428479
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm trying to recreate the error on my machine. I added programs.virt-manager.enable to my config, which created /etc/dconf/profile/user containing the same file-db line that was causing the error.
> 
> Yeah but you're probably running under COSMIC with a `DCONF_PROFILE` that's something other than `user`

I was running it under Sway when I tested those, I made sure it was unset.
