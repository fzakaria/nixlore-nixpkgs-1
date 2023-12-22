From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Fri, 22 Dec 2023 11:21:46 +0000
Message-ID: <271071.c1867569478@nixpkgs.nixlore.dev>
In-Reply-To: <271071@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#issuecomment-1867569478
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a great improvement and would like to see it merged. From my quick look at the changes they look good, but I explicitly didn't think about potential breakages because I'm assuming they'll be fixed in #273719 

I found this PR because I'm documenting some stuff related to `appimageTools` in #276029, and this PR would change some text there, so I'll keep an eye on it to update the docs accordingly.
