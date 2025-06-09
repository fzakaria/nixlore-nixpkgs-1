From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: improve error messages a little bit
Date: Mon, 09 Jun 2025 20:27:33 +0000
Message-ID: <415388.c2956944998@nixpkgs.nixlore.dev>
In-Reply-To: <415388@nixpkgs.nixlore.dev>
References: <415388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415388#issuecomment-2956944998
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I'd be interested in merging a thorough copy-editing of all these buildEnv strings.

I'm not sure if there's any others that I could meaningfully improve. I had a cursory glance around the file and did find some bad looking errors but I'm not sure what circumstances they arise under so don't have the ability to make improvements.

It's also my understanding that this is supposed to replicate the built-in builder but externally. @k900 said on matrix that they were considering riir it, which is also possible.

One thing that would be absolutely amazing is having some idea how to suggest the user could debug the eval side of it to understand where a given derivation came from, but this is part of a broader "i want to break into a debugger on a condition" thought. That would be the most ideal final state I think.
