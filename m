From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.rustaceanvim: 9.2.22 -> 9.2.23
Date: Fri, 11 Dec 2026 22:44:33 +0000
Message-ID: <601060.c7637479186@nixpkgs.nixlore.dev>
In-Reply-To: <601060@nixpkgs.nixlore.dev>
References: <601060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601060#issuecomment-7637479186
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601060`
Commit: `e4b566ca4bfd176a750f16d8f6343d002cce62e5`

---
### `aarch64-linux`

  ❌ 3 packages failed to build:

- lua51Packages.rustaceanvim
- luajitPackages.rustaceanvim
- vimPlugins.rustaceanvim

---
### `aarch64-darwin`

  ✅ 3 packages built:

- lua51Packages.rustaceanvim
- luajitPackages.rustaceanvim
- vimPlugins.rustaceanvim

---

lua51Packages.rustaceanvim
<pre>Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Running phase: checkPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;checkPhase&quot;}
Executing bustedCheckPhase
/nix/store/cwm2200bv3hr1lnm2lq6lg69m5jhvz3f-lua5.1-nlua-0.3.1-1/bin/nlua
●●●●●●●●●●●●●
13 successes / 0 failures / 1 error / 0 pending : 59.76961 seconds

Error → spec/integration/lsp_spec.lua @ 250
RustLsp commands setup
spec/integration/lsp_spec.lua:115: rust-analyzer did not finish initializing the workspace

stack traceback:
	spec/integration/lsp_spec.lua:115: in function &#x27;start_client&#x27;
	spec/integration/lsp_spec.lua:251: in function &lt;spec/integration/lsp_spec.lua:250&gt;

E5113: Lua chunk: [NULL]</pre>

luajitPackages.rustaceanvim
<pre>Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Running phase: checkPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;checkPhase&quot;}
Executing bustedCheckPhase
/nix/store/fh52jsq8yyzvivwr4xdgbp6py3q1xj6a-luajit2.1-nlua-0.3.1-1/bin/nlua
●●●●●●●●●●●●●
13 successes / 0 failures / 1 error / 0 pending : 62.005349 seconds

Error → spec/integration/lsp_spec.lua @ 250
RustLsp commands setup
spec/integration/lsp_spec.lua:115: rust-analyzer did not finish initializing the workspace

stack traceback:
	spec/integration/lsp_spec.lua:115: in function &#x27;start_client&#x27;
	spec/integration/lsp_spec.lua:251: in function &lt;spec/integration/lsp_spec.lua:250&gt;

E5113: Lua chunk: [NULL]</pre>
