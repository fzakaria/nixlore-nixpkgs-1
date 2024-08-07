From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] librnd, pcb-rnd, sch-rnd init
Date: Wed, 07 Aug 2024 12:20:34 +0000
Message-ID: <332648.c2273341068@nixpkgs.nixlore.dev>
In-Reply-To: <332648@nixpkgs.nixlore.dev>
References: <332648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332648#issuecomment-2273341068
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding @fricklerhandwerk as Igor (who wrote this software) mentioned that you once were in contact w.r.t. nix packaging.

Igor is not happy to have it all bundled together in one package, and would like to have the plug-ins separate. How this can be done, would need to be discussed, as I could see how to package things as separate sub-packages `pcb-rnd.foobarplugin`, but then, since NixOS does not have the concept of 'metapackages' that bundle together a set of choices, this might be tricky. So for now, as first step, I compile all plugins and put them in the respective package.

But maybe there is something else possible that I don't know yet as relative Nix-noob, so I'd like to have some advice for future suggestions.
