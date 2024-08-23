From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aquamarine: drop upstreamed patch
Date: Fri, 23 Aug 2024 07:24:08 +0000
Message-ID: <336699.c2306460636@nixpkgs.nixlore.dev>
In-Reply-To: <336699@nixpkgs.nixlore.dev>
References: <336699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336699#issuecomment-2306460636
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've always been against patching a package on staging that mainly gets updates on master. This can create additional hassle when master is merged to staging. 

For future changes like these and considering the backwards compatibility of the patch, I think further patches for staging should go to master. But let's merge this one.
