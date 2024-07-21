From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3: fix build on staging-next
Date: Sun, 21 Jul 2024 03:37:28 +0000
Message-ID: <328799.c2241447389@nixpkgs.nixlore.dev>
In-Reply-To: <328799@nixpkgs.nixlore.dev>
References: <328799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328799#issuecomment-2241447389
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3.13 failure looks unrelated -- patch doesn't apply
```
error: builder for '/nix/store/pkgi12vak9416qcild364nqak5w6x6m7-python3-3.13.0b4.drv' failed with exit code 1;
       last 10 log lines:
       > Hunk #1 succeeded at 46 (offset 6 lines).
       > applying patch /nix/store/qy6yc7y93ljb5ad8a0f8q5nv652lycah-darwin-libutil.patch
       > patching file Modules/posixmodule.c
       > Hunk #1 succeeded at 8689 (offset 1431 lines).
       > applying patch /nix/store/rclmf2p7da0vnl77aac4rd0fklzvh6gs-0001-Fix-build-with-_PY_SHORT_FLOAT_REPR-0.patch
       > patching file Include/internal/pycore_dtoa.h
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 3 out of 3 hunks ignored -- saving rejects to file Include/internal/pycore_dtoa.h.rej
       For full logs, run 'nix-store -l /nix/store/pkgi12vak9416qcild364nqak5w6x6m7-python3-3.13.0b4.drv'
```
