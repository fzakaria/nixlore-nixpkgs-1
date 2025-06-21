From: "ArchercatNEO" <ArchercatNEO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {python313Packages.pyliblo,raysession}: drop
Date: Sat, 21 Jun 2025 14:27:08 +0000
Message-ID: <418499.c2993609201@nixpkgs.nixlore.dev>
In-Reply-To: <418499@nixpkgs.nixlore.dev>
References: <418499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418499#issuecomment-2993609201
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/Houston4444/RaySession/blob/4615d1a9de5573acaca10f31fed54495499a9c7a/INSTALL.md?plain=1#L72

What do you intend by this? The fork mentioned is the one I mentioned in option 2. We do not currently package the fork and option 2 is precisely to replace pyliblo with its fork. It would have to be "messing with the pyliblo expression" since the src needs to change. I have tested it and fixes the build problem on python 3.13 but obviously won't fix the missing `cgitb` module (which would be its own PR).

If you support moving to the fork I can make a different PR to do just that and we can close this one without merge.
