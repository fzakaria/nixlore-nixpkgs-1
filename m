From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ctranslate2
Date: Thu, 27 Mar 2025 23:50:25 +0000
Message-ID: <390540.c2759839970@nixpkgs.nixlore.dev>
In-Reply-To: <390540@nixpkgs.nixlore.dev>
References: <390540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390540#issuecomment-2759839970
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce.

```
❯ NIXPKGS_ALLOW_UNFREE=1 nom-build --arg config '{ cudaSupport = true; }' -A ctranslate2
Finished at 00:50:09 after 0s
/nix/store/srdpqsl2a9q1d431hc3fqwys29pvr1ns-ctranslate2-4.5.0
```

https://hydra.nix-community.org/job/nixpkgs/cuda/ctranslate2.x86_64-linux
