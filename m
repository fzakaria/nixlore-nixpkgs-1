From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: avoid drawing in development dependencies from nix 2.29 on runtime
Date: Mon, 16 Jun 2025 04:31:56 +0000
Message-ID: <417078.c2975070147@nixpkgs.nixlore.dev>
In-Reply-To: <417078@nixpkgs.nixlore.dev>
References: <417078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417078#issuecomment-2975070147
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The VM test still seems to be happy, I only see this but it doesn't seem to affect the result:

```
machine # [   32.811979] hydra-server[1329]: Attempt to call undefined import method with arguments ("5.70") via package "Catalyst::Runtime" (Perhaps you forgot to load the package?) at /nix/store/0lnla6ngbv4cxsjd0q02g95jj481ksrl-hydra-0-unstable-2025-05-27/libexec/hydra/lib/Hydra.pm line 10.
machine: (finished: must succeed: hydra-create-user admin --role admin --password admin, in 8.26 seconds)
```

Otherwise I think this makes sense, though my perl knowledge is not the greatest.
