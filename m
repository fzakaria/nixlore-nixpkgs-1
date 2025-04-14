From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialgram: 5.12.5.1 -> 5.13.1.1
Date: Mon, 14 Apr 2025 19:55:24 +0000
Message-ID: <398549.c2802842067@nixpkgs.nixlore.dev>
In-Reply-To: <398549@nixpkgs.nixlore.dev>
References: <398549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398549#issuecomment-2802842067
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems the patch needs update
```
error: builder for '/nix/store/mr7gcznanhsr5hw59zadmzccxr349x6q-materialgram-unwrapped-5.13.1.1.drv' failed with exit code 1;
       last 16 log lines:
       > Running phase: qtPreHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/q2a96b2yfm472wxamli22idn1fzkqapd-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/n5v7364m1249wrqahv1im9521badw9ls-qt-6.9.patch
       > patching file Telegram/SourceFiles/media/view/media_view_pip.cpp
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file Telegram/SourceFiles/media/view/media_view_pip.cpp.rej
       > patching file Telegram/lib_base/base/platform/linux/base_linux_xdp_utilities.cpp
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 2 out of 2 hunks ignored -- saving rejects to file Telegram/lib_base/base/platform/linux/base_linux_xdp_utilities.cpp.rej
```
