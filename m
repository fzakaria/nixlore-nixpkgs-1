From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: 0.5.1 -> 0.5.4
Date: Sun, 01 Dec 2024 09:36:59 +0000
Message-ID: <360651.c2509657662@nixpkgs.nixlore.dev>
In-Reply-To: <360651@nixpkgs.nixlore.dev>
References: <360651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360651#issuecomment-2509657662
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@getchoo currently, I'm having a trouble when building according to your comment (I probably misunderstood you tbh). I got the error below. This is the source https://gist.github.com/tengkuizdihar/f31346ea1ee11842ddf1b2dec7410a3f.

```bash
error: builder for '/nix/store/qs6pb8fdvlzxm72c35mqfhx88mw6ccpm-treedome-0.5.3.drv' failed with exit code 1;
       last 10 log lines:
       > Executing yarnConfigHook
       > yarn config v1.22.22
       > success Set "yarn-offline-mirror" to "/nix/store/d3sfqjy65xlmg0zcnia38p5fjq3cim6z-offline".
       > Done in 0.02s.
       >
       > syntax: fixup-yarn-lock [path to yarn.lock] [options]
       >
       > Options:
       >   -h --help         Show this help
       >   -v --verbose      Verbose output
       For full logs, run 'nix log /nix/store/qs6pb8fdvlzxm72c35mqfhx88mw6ccpm-treedome-0.5.3.drv'.
error: 1 dependencies of derivation '/nix/store/zkw7fp5b7lb865z5mw50d9ya89vqry8k-review-shell.drv' failed to build
```

The one that's on the tree currently is everything you said, except https://github.com/NixOS/nixpkgs/pull/360651#discussion_r1864722506. I honestly want to make it as you've said, but currently I still don't understand your comment.
