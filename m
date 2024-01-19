From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manticoresearch: 6.2.0 -> 6.2.12
Date: Fri, 19 Jan 2024 09:38:49 +0000
Message-ID: <281996.c1900067776@nixpkgs.nixlore.dev>
In-Reply-To: <281996@nixpkgs.nixlore.dev>
References: <281996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281996#issuecomment-1900067776
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I try and build on macos, I get this in the fixup phase:

```
@nix { "action": "setPhase", "phase": "fixupPhase" }
Running phase: fixupPhase
checking for references to /private/tmp/nix-build-manticoresearch-6.2.12.drv-0/ in /nix/store/4ag8w5vv22qsq8m667axdk1f1ckp96p4-manticoresearch-6.2.12...
patching script interpreter paths in /nix/store/4ag8w5vv22qsq8m667axdk1f1ckp96p4-manticoresearch-6.2.12
stripping (with command strip and flags -S) in  /nix/store/4ag8w5vv22qsq8m667axdk1f1ckp96p4-manticoresearch-6.2.12/bin
chmod: changing permissions of '/nix/store/mm2a0mpi7d0cyk84qagc92yq6v8pk00p-source/dist/deb/manticore.service.in': Operation not permitted
/nix/store/8sqsglvyvy56ckbazl8k6pxk8x4wwvj2-stdenv-darwin/setup: line 140: pop_var_context: head of shell_variables not a function context
```
