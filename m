From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antares: 0.7.24 -> 0.7.28
Date: Mon, 26 Aug 2024 20:22:30 +0000
Message-ID: <335924.c2311017953@nixpkgs.nixlore.dev>
In-Reply-To: <335924@nixpkgs.nixlore.dev>
References: <335924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335924#issuecomment-2311017953
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok I will try to do so.
however I face the npm cache error again 
 ```
Installing dependencies
npm error code ENOTCACHED
npm error request to https://registry.npmjs.org/zip-stream failed: cache mode is 'only-if-cached' but no cached response is available.

npm error Log files were not written due to an error writing to the directory: /nix/store/pn3ar164gq31lqky1jjk1f4yga7nprh1-antares-0.7.28-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ "--legacy-peer-deps" ]`

```
