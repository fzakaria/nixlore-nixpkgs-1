From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lakectl: 1.53.1 -> 1.54.0
Date: Sun, 13 Apr 2025 09:36:34 +0000
Message-ID: <397628.c2799880546@nixpkgs.nixlore.dev>
In-Reply-To: <397628@nixpkgs.nixlore.dev>
References: <397628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397628#issuecomment-2799880546
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @GaetanLepage !
> 
> I tried to build this locally, it seems to build fine, but I'm not sure regarding the failed checks from the CI, seems unrelated to lakectl can these be ignored or any suggestion how these can be fixed ?
> 
> Command I used to build locally:
> 
> ```
> nix build github:r-ryantm/nixpkgs/caac3796e052cb71df83ce3d0565e295e03991a2#lakectl
> ```

Yes, the eval was failing for no apparent reason. I have restarted it and it passed.
