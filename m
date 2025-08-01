From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages should be more easily overridable
Date: Fri, 01 Aug 2025 16:25:50 +0000
Message-ID: <375431.c3145121826@nixpkgs.nixlore.dev>
In-Reply-To: <375431@nixpkgs.nixlore.dev>
References: <375431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375431#issuecomment-3145121826
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The key literally doesn't matter what it's set to in the set, it just makes it more organized for getVersionFile & the directory structure.

Not clear to me quite what you meant by this. Which key? Which set?

> ditching the current way it splices and go with how GCC NG does it

This sounds like it will solve the issue of applying overrides to the runtimes, right? That sounds great if so. I don't have a complete image of your vision yet if you're able to elaborate further how this works on the GCC side or how it is different from the LLVM side but excited to see where this is going. It will be great if we have a straightfoward way to apply overrides.
