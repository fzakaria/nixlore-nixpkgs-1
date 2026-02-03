From: "DADA30000" <DADA30000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Tue, 03 Feb 2026 16:45:07 +0000
Message-ID: <363992.c3842427128@nixpkgs.nixlore.dev>
In-Reply-To: <363992@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#issuecomment-3842427128
X-GitHub-Login: DADA30000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > why pgo is disabled?
> > > Working on this again! I can't seem to find a way where I can apply patches directly from source zenbrowser and surfer. Does any zen maintainer in a comment can tell me the steps that surfer goes through, because in order to get this out it needs to not rely on surfer?
> > > CC @mr-cheffy
> > 
> > 
> > maybe like just run find that finds .patch files and executes patch in engine dir for each of them?
> 
> It's not just the `.patch` it has turned out more complicated.

ah, yeah, I can see, there are also prefs and other stuff
