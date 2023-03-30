From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to a different default builder language
Date: Thu, 30 Mar 2023 22:03:09 +0000
Message-ID: <295040.c1988794362@nixpkgs.nixlore.dev>
In-Reply-To: <295040@nixpkgs.nixlore.dev>
References: <295040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295040#issuecomment-1988794362
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bash is a pain to use

For more basic and intermediate things it is perfect but as soon as you are doing complicated logic and calculations you are probably better off to use something sophisticated with data types.



> replacement of bash with Ruby

IMO not suitable because ruby is (very) slow and has attitude towards monkey patching which makes it often hard to discover where things are really coming from.

> switch from bash to oil shell

Also it requires python2.7 as of writing and not all scripts are compatible with it, so we would sometimes need to drop to bash which is probably fine.

> These could be turned into an RPC interface. The RPC interface could wrap the existing bash-based logic (essentially a shell backdoor) or the stdenv interfaces could be ~ossified~ standardized into a well-defined api.

You mean as new bash builtins written in C code? https://blog.dario-hamidi.de/a/build-a-bash-builtin
