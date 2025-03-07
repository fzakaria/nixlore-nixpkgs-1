From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: 6.3.3 -> 7.0.0
Date: Fri, 07 Mar 2025 08:25:08 +0000
Message-ID: <365963.c2705822580@nixpkgs.nixlore.dev>
In-Reply-To: <365963@nixpkgs.nixlore.dev>
References: <365963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365963#issuecomment-2705822580
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Always love a good error logging that only shows warnings; thanks Yarn... But OK, that sounds annoying. Is that something you could do with the packaged version 6.3.3?

There is now a Peertube 7.0.1 and almost a 7.1.0, so I'm wondering if we shouldn't just drop this PR anyways.

25 Feb 2025 15:18:06 ᎠᎡ. Ѕϵrgϵ Ѵictor ***@***.***>:

> 
>      [Image][ser][https://avatars.githubusercontent.com/u/231537?s=20&v=4]*ser* left a comment (NixOS/nixpkgs#365963)[https://github.com/NixOS/nixpkgs/pull/365963#issuecomment-2682124015]
>     
> 
> It works for me with a major exception: yarn refuses to compile plugins:
> 
> *lut 25 14:11:11 nixpetb peertube[3000]: [montreal.tube:443] 2025-02-25 14:11:11.177 error: Cannot register plugins and themes. {
> lut 25 14:11:11 nixpetb peertube[3000]:   "err": {
> lut 25 14:11:11 nixpetb peertube[3000]:     "err": {
> lut 25 14:11:11 nixpetb peertube[3000]:       "stack": "Error: Command failed: yarn install --pure-lockfile\nwarning package.json: No license field\nwarning Skipping preferred cache folder \"/nix/store/r5swh9f22zazycyhjfp6k7df1bwwh4yi-peertube-7.0.0/.cache/yarn\" because it is not writable.\nwarning Selected the next writable cache folder in the list, will be \"/tmp/.yarn-cache-996\".\nwarning No license field\n\n    at ChildProcess.exithandler (node:child_process:422:12)\n    at ChildProcess.emit (node:events:517:28)\n    at maybeClose (node:internal/child_process:1098:16)\n    at ChildProcess._handle.onexit (node:internal/child_process:303:5)",
> lut 25 14:11:11 nixpetb peertube[3000]:       "message": "Command failed: yarn install --pure-lockfile\nwarning package.json: No license field\nwarning Skipping preferred cache folder \"/nix/store/r5swh9f22zazycyhjfp6k7df1bwwh4yi-peertube-7.0.0/.cache/yarn\" because it is not writable.\nwarning Selected the next writable cache folder in the list, will be \"/tmp/.yarn-cache-996\".\nwarning No license field\n",
> lut 25 14:11:11 nixpetb peertube[3000]:       "code": null,
> lut 25 14:11:11 nixpetb peertube[3000]:       "killed": false,
> lut 25 14:11:11 nixpetb peertube[3000]:       "signal": "SIGSYS",
> lut 25 14:11:11 nixpetb peertube[3000]:       "cmd": "yarn install --pure-lockfile"
> lut 25 14:11:11 nixpetb peertube[3000]:     },
> lut 25 14:11:11 nixpetb peertube[3000]:     "stdout": "yarn install v1.22.22\n[1/4] Resolving packages...\n[2/4] Fetching packages...\n[3/4] Linking dependencies...\n",
> lut 25 14:11:11 nixpetb peertube[3000]:     "stderr": "warning package.json: No license field\nwarning Skipping preferred cache folder \"/nix/store/r5swh9f22zazycyhjfp6k7df1bwwh4yi-peertube-7.0.0/.cache/yarn\" because it is not writable.\nwarning Selected the next writable cache folder in the list, will be \"/tmp/.yarn-cache-996\".\nwarning No license field\n"
> lut 25 14:11:11 nixpetb peertube[3000]:   }
> lut 25 14:11:11 nixpetb peertube[3000]: }
> *
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/365963#issuecomment-2682124015], or unsubscribe[https://github.com/notifications/unsubscribe-auth/ABNFOWUHJLWE2WMJYVADOGT2RR3RVAVCNFSM6AAAAABTZCQ2JKVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDMOBSGEZDIMBRGU].
> You are receiving this because you authored the thread.
>
