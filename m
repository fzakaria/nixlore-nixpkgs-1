From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: use system compression programs
Date: Sat, 28 Oct 2023 12:47:25 +0000
Message-ID: <263848.c1783800208@nixpkgs.nixlore.dev>
In-Reply-To: <263848@nixpkgs.nixlore.dev>
References: <263848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263848#issuecomment-1783800208
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, the only relevant plugin seems to be the *additional formats* one. the other 2 plugins have security issues or are now obsolete because 7zip got support for the formats they added.

the plugins are really just more executables installed into `res/bin`. for nixpkgs, all those executables would have to be packaged for in nixpkgs first.
