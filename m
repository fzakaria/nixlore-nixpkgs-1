From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchShebangs doesn't patch hidden files
Date: Fri, 22 Mar 2024 23:41:00 +0000
Message-ID: <297044.c2016148578@nixpkgs.nixlore.dev>
In-Reply-To: <297044@nixpkgs.nixlore.dev>
References: <297044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297044#issuecomment-2016148578
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 `wrapProgram` moves its input to `.${filename}-unwrapped`.

the wrapper script gets patched, but the original program doesn't.
