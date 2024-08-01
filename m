From: "Lenchog" <Lenchog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Thu, 01 Aug 2024 07:05:38 +0000
Message-ID: <327982.c2262206276@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2262206276
X-GitHub-Login: Lenchog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to write a package for it based on the package for the floorp browser, but it's not working for some reason. I get this error:
 ```
 > Running phase: patchPhase
       > applying patch /nix/store/9lx1746yy56pn3dpc35l1xr6l3lykbin-env_var_for_system_dir-ff111.patch
       > patching file toolkit/xre/nsXREDirProvider.cpp
       > applying patch /nix/store/6wsdh6246xbmlv3jr5q7qpl9ay3acq04-no-buildconfig-ffx121.patch
       > patching file docshell/base/nsAboutRedirector.cpp
       > Hunk #1 succeeded at 73 (offset -15 lines).
       > patching file toolkit/content/jar.mn
       > Hunk #1 FAILED at 41.
       > 1 out of 1 hunk FAILED -- saving rejects to file toolkit/content/jar.mn.rej
```
This is my first time packaging something so I don't really know how to fix it
