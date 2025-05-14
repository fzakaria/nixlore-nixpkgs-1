From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corestore: init at 7.1.0
Date: Wed, 14 May 2025 10:59:32 +0000
Message-ID: <403881.c2879757288@nixpkgs.nixlore.dev>
In-Reply-To: <403881@nixpkgs.nixlore.dev>
References: <403881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403881#issuecomment-2879757288
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a newer version `v7.4.2` I want to bump to, but there's an error I cannot get past. I've tried making the cache writable, set npmFlags but nothing. Something I might be missing?
> 
> ```
> > Installing dependencies
>        > npm error code ENOTCACHED
>        > npm error request to https://registry.npmjs.org/z32 failed: cache mode is 'only-if-cached' but no cached response is available.
>        > npm error Log files were not written due to an error writing to the directory: /nix/store/lk62hgmfp8rl5c9k6i1mvapnbihfvd2p-corestore-7.4.2-npm-deps/_logs
>        > npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
>        >
>        > ERROR: npm failed to install dependencies
>        >
>        > Here are a few things you can try, depending on the error:
>        > 1. Set `makeCacheWritable = true`
>        >   Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
>        > 2. Set `npmFlags = [ "--legacy-peer-deps" ]`
>        >
>        For full logs, run:
> ```

You need to regenerate the lockfile
