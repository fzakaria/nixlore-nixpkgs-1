From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eslint: 9.10.0 -> 9.20.0
Date: Sun, 09 Feb 2025 10:15:59 +0000
Message-ID: <380585.c2646161782@nixpkgs.nixlore.dev>
In-Reply-To: <380585@nixpkgs.nixlore.dev>
References: <380585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380585#issuecomment-2646161782
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently build fails with 
```
       > \\\Installing dependencies
       > npm error code ENOTCACHED
       > npm error request to https://registry.npmjs.org/@arethetypeswrong%2fcli failed: cache mode is 'only-if-cached' but no cached response is available.
       > npm error Log files were not written due to an error writing to the directory: /nix/store/15dw5b9adm1k07hjnnmd8gfldywhk484-eslint-9.12.0-npm-deps/_logs
       > npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
       >
       > ERROR: npm failed to install dependencies
       >
       > Here are a few things you can try, depending on the error:
       > 1. Set `makeCacheWritable = true`
       >   Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
       > 2. Set `npmFlags = [ "--legacy-peer-deps" ]`
       >
```
