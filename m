From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: elfutils (i686-linux)
Date: Thu, 01 Aug 2024 13:01:52 +0000
Message-ID: <329218.c2262984285@nixpkgs.nixlore.dev>
In-Reply-To: <329218@nixpkgs.nixlore.dev>
References: <329218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329218#issuecomment-2262984285
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know why you don't get it from a substitute server? 

I don't get it from a substitute server because I've disabled substitute servers that I have no control over. I prefer building packages on my own machines.

> It seems to build fine on hydra.

@trofi Where can I see the Hydra build log for `pkgsi686Linux.elfutils` on the 24.05 branch?

My search only revealed builds for x86_64-linux and aarch64-linux: https://hydra.nixos.org/eval/1807987?filter=elfutils&compare=1807954&full=

~~Another search also revealed this build, but this is for the master branch, not 24.05: https://hydra.nixos.org/job/nixpkgs/trunk/elfutils.i686-linux~~ **Edit:** these are from 2017, so they're not relevant to this issue.

> Any unusual setup you might have done that could break it?

No, nothing I can think of...
