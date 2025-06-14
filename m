From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc13: 13.3.0 -> 13.4.0
Date: Sat, 14 Jun 2025 01:53:32 +0000
Message-ID: <414678.c2972100564@nixpkgs.nixlore.dev>
In-Reply-To: <414678@nixpkgs.nixlore.dev>
References: <414678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414678#issuecomment-2972100564
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
gcc-aarch64-darwin> applying patch /nix/store/zdwb2fjs8076hmkiwa5cjjy1m1xxlpyd-cfi_startproc-reorder-label-2.diff
gcc-aarch64-darwin> patching file libgcc/config/aarch64/lse.S
gcc-aarch64-darwin> Hunk #1 FAILED at 197.
gcc-aarch64-darwin> 1 out of 1 hunk FAILED -- saving rejects to file libgcc/config/aarch64/lse.S.rej
```

I tried recreating `cfi_startproc-reorder-label-2.diff` on the updated source which resulted in a patch identical to `cfi_startproc-reorder-label-09-1.diff` which is already applied, so i tried dropping `cfi_startproc-reorder-label-2.diff` and the build succeeded

If you want access to a darwin machine then I think the nix-community darwin builders are a great choice.
