From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencommit: 3.2.7 -> 3.2.9
Date: Mon, 07 Jul 2025 12:24:28 +0000
Message-ID: <423185.c3044829557@nixpkgs.nixlore.dev>
In-Reply-To: <423185@nixpkgs.nixlore.dev>
References: <423185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423185#issuecomment-3044829557
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423185`
Commit: `b9ff39e76b6075636ebcceabd0ff87e26d1596c7`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- opencommit

---

Error logs: `x86_64-linux`

opencommit
<pre>source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/hp65grhsyw96b4jj1r49vf8p4bp9j7w2-opencommit-3.2.9-npm-deps/package-lock.json
Setting npm_config_cache to /nix/store/hp65grhsyw96b4jj1r49vf8p4bp9j7w2-opencommit-3.2.9-npm-deps
Installing dependencies
npm error code ENOTCACHED
npm error request to https://registry.npmjs.org/@clack%2fprompts failed: cache mode is &#x27;only-if-cached&#x27; but no cached response is available.
npm error Log files were not written due to an error writing to the directory: /nix/store/hp65grhsyw96b4jj1r49vf8p4bp9j7w2-opencommit-3.2.9-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>
