From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lzextras: 0.1.19 -> 0.2.1
Date: Fri, 21 Feb 2025 13:54:06 +0000
Message-ID: <383532.c2674613882@nixpkgs.nixlore.dev>
In-Reply-To: <383532@nixpkgs.nixlore.dev>
References: <383532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383532#issuecomment-2674613882
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the error I have:
```
●●●●●●●✱●●●✱
10 successes / 0 failures / 2 errors / 0 pending : 0.030563 seconds

Error → spec/lsp_spec.lua @ 12
lzextras.lsp
spec/lsp_spec.lua:14: attempt to index field 'h' (a nil value)

stack traceback:
        spec/lsp_spec.lua:14: in function <spec/lsp_spec.lua:12>


Error → spec/merge_spec.lua @ 45
lzextras.merge can be triggered by trigger function
spec/merge_spec.lua:70: attempt to index field 'h' (a nil value)

stack traceback:
        spec/merge_spec.lua:70: in function <spec/merge_spec.lua:45>

E5113: Error while calling lua chunk: [NULL]
```
