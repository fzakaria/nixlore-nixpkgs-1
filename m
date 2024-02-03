From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Houdoku
Date: Sat, 03 Feb 2024 23:58:40 +0000
Message-ID: <284248.c1925490925@nixpkgs.nixlore.dev>
In-Reply-To: <284248@nixpkgs.nixlore.dev>
References: <284248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284248#issuecomment-1925490925
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to package it, but i was stuck at local dependency, [here is my gist](https://gist.github.com/raspher/84f073326b7afe2087b0390da9598756)

```
       > yarn install v1.22.19
       > [1/4] Resolving packages...
       > error Package "canvas" refers to a non-existing file '"/build/deps/houdoku/.erb/pkg/canvas"'.
       > info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
       > 
       For full logs, run 'nix-store -l /nix/store/3y3l75pdi7dady9sqc4f5ahyhq0yi7k9-houdoku-modules-2.14.0.drv'.
error: 1 dependencies of derivation '/nix/store/53drysanjbln3p0rczn9ylphli8dxykw-houdoku-2.14.0.drv' failed to build
```

Feel free to take it and use it, maybe you know how to fix this build
