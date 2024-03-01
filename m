From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `patchShebangs` should error when unable to patch a shebang
Date: Fri, 01 Mar 2024 23:26:17 +0000
Message-ID: <289101.c1974066375@nixpkgs.nixlore.dev>
In-Reply-To: <289101@nixpkgs.nixlore.dev>
References: <289101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289101#issuecomment-1974066375
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> some scripts only used by project maintainers may cause the build to fail

we could simply ignore/remove those scripts though, no?
