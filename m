From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Insync: bugfix of 3.8.6.50504, and upgrade to 3.8.7.50516
Date: Sat, 27 Jan 2024 20:16:38 +0000
Message-ID: <279426.c1913324605@nixpkgs.nixlore.dev>
In-Reply-To: <279426@nixpkgs.nixlore.dev>
References: <279426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279426#issuecomment-1913324605
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you apply this PR #267504 and check if it fixes the /etc/mtab issue?
> 
> i don't have a way to test this as it requires glx and the usual trick of `QT_XCB_GL_INTEGRATION=none` is not working

Thanks for digging this out.

I just tried, it indeed solved the core problem. Let me comment back to that PR.
