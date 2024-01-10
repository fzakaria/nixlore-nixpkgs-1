From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] openexr 3
Date: Wed, 10 Jan 2024 01:58:08 +0000
Message-ID: <279061.c1884070248@nixpkgs.nixlore.dev>
In-Reply-To: <279061@nixpkgs.nixlore.dev>
References: <279061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279061#issuecomment-1884070248
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing only a few packages over to openexr 3 selectively is also turning out to be a bad idea.  
For instance, updating openexr dependency of pkgs.openimageio will make the pkgs.blender build fail, unless the pkgs.alembic and pkgs.blender dependencies of openexr are also updated (but then it 'just works' and is detected as offically supported).

So I'm once again questioning if globally changing over to openexr3 and then fixing the breakages one by one is not the best option.
