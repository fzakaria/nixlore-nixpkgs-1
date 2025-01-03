From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: firebase-tools
Date: Fri, 03 Jan 2025 23:26:17 +0000
Message-ID: <369813.c2569929554@nixpkgs.nixlore.dev>
In-Reply-To: <369813@nixpkgs.nixlore.dev>
References: <369813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369813#issuecomment-2569929554
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the patch was merged and indeed it's not quite what we need -- there's still an old copy of ajv around causing trouble. 

I tried adding a global "nan" override and that works. I'm about to file the PR and then work on getting this upstream.
