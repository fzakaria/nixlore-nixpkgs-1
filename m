From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Fri, 31 Jan 2025 22:47:49 +0000
Message-ID: <374944.c2628525552@nixpkgs.nixlore.dev>
In-Reply-To: <374944@nixpkgs.nixlore.dev>
References: <374944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944#issuecomment-2628525552
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got the sucker. `updateAutotoolsGnuConfigScriptsPhase` was replacing a pair of autotools scripts (why did they include these?) in the body of the app (seriously, WTF?). I was able to fix it with `dontUpdateAutotoolsGnuConfigScripts = true;`

Nobody's going to get this joke, but:

**BAL** Nasty. 
**KON** Yeah.

P.S. If you get the joke, we may have worked together. Moof!
