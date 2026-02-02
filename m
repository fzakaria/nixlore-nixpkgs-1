From: "DADA30000" <DADA30000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Mon, 02 Feb 2026 22:34:35 +0000
Message-ID: <363992.c3837647823@nixpkgs.nixlore.dev>
In-Reply-To: <363992@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#issuecomment-3837647823
X-GitHub-Login: DADA30000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

why pgo is disabled?

> Working on this again! I can't seem to find a way where I can apply patches directly from source zenbrowser and surfer. Does any zen maintainer in a comment can tell me the steps that surfer goes through, because in order to get this out it needs to not rely on surfer?
> 
> CC @mr-cheffy

maybe like just run find that finds .patch files and executes patch in engine dir for each of them?
