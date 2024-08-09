From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llef: unstable-2023-10-18 -> 1.1.0
Date: Fri, 09 Aug 2024 08:08:03 +0000
Message-ID: <303800.c2277396666@nixpkgs.nixlore.dev>
In-Reply-To: <303800@nixpkgs.nixlore.dev>
References: <303800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303800#issuecomment-2277396666
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Btw should we maybe add recurseForDerivations to namespaces under `llvmPackages`?
> 
> 
> 
> This is being done in #333146 

No it's not. The referenced PR only tags `llvmPackages` with `recurseForDerivations` but what I meant was tagging `lldbPlugins`, `tools`, etc so that stuff that's down there but not reexported (like llef, in contrast to lldb, which is in llvmPackages.tools.lldb, but gets reexported further up) is searchable. Currently it's impossible to know `lldbPlugins` is even a thing
