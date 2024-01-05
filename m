From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolve-march-native: 2.2.0 -> 5.0.2
Date: Fri, 05 Jan 2024 17:00:41 +0000
Message-ID: <278955.c1878985429@nixpkgs.nixlore.dev>
In-Reply-To: <278955@nixpkgs.nixlore.dev>
References: <278955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278955#issuecomment-1878985429
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 278955` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- resolve-march-native
- resolve-march-native.dist

~In case someone wants to check for the program output, please be aware that one has to use an unwrapped gcc and not the default gcc-wrapper.~

~Not sure if that should be addressed by a wrapper (nothing for the patch here) or can we just put in gcc-unwrapped instead gcc? Otherwise the program always will print `-march=x86-64`~

~edit: using gcc-unwrapped seems to work at first check.  I can create a PR if you like after this is merged, in case you dont want to dig into it.  --> I just created https://github.com/NixOS/nixpkgs/pull/278964~
edit: forget about that PR, i am not sure why it  was printing just x86-64 on one system (but being a zvenv1), but on another machine that was not reproducible.
