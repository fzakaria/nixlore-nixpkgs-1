From: "SpriteOvO" <SpriteOvO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_jextract_2023-11-27_(JDK_21)_=E2=86=92_22-j?= =?utf-8?q?extract+3-13_(2024/2/21)?=
Date: Fri, 22 Mar 2024 21:53:55 +0000
Message-ID: <293102.c2015989568@nixpkgs.nixlore.dev>
In-Reply-To: <293102@nixpkgs.nixlore.dev>
References: <293102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293102#issuecomment-2015989568
X-GitHub-Login: SpriteOvO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can open a PR to update jextract after #295440 gets merged.

Nice to hear that, and thanks for your work!

> is there really value in keeping a jextract version compatible with JDK21?

IMO, I think it's worth. The point is that JDK 21 is a LTS version, some downstreams prefer to use a LTS version of JDK to develop their projects. For them, if we don't keep JDK 21's `jextract`, this will be unavailable to them unless they give up on choosing LTS and do some extra effort - porting their project to a newer version of JDK.
