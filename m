From: "hgl" <hgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.types.addCheck is broken
Date: Sat, 19 Jul 2025 02:08:16 +0000
Message-ID: <396021.c3091388868@nixpkgs.nixlore.dev>
In-Reply-To: <396021@nixpkgs.nixlore.dev>
References: <396021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396021#issuecomment-3091388868
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if [my question asked in the forum](https://discourse.nixos.org/t/lib-types-addcheck-lib-types-submodule-doesnt-seem-to-work/66898/2) relates to this.

I expect Integrity checking for a submodule to be a pretty common thing to do, but I haven't been able to find an example in the code base. What's the proper way if not `addCheck`? Using assertions doesn't feel right, since they live outside the type system, and every call site needs to know to how to check the value.
