From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Electron updates
Date: Wed, 06 Dec 2023 13:14:09 +0000
Message-ID: <271677.rc1417278342@nixpkgs.nixlore.dev>
In-Reply-To: <271677.patch.17ca7f652958@nixpkgs.nixlore.dev>
References: <271677@nixpkgs.nixlore.dev> <271677.patch.17ca7f652958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271677#discussion_r1417278342
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/chromium-120-llvm-16.patch b/pkgs/applications/networking/browsers/chromium/chromium-120-llvm-16.patch

This patch would have been more fitting in the [`./patches`](https://github.com/NixOS/nixpkgs/tree/a7153d8843a2b087f69575a93653155c592b71ca/pkgs/applications/networking/browsers/chromium/patches) directory, but given https://github.com/NixOS/nixpkgs/blob/a7153d8843a2b087f69575a93653155c592b71ca/pkgs/applications/networking/browsers/chromium/cross-compile.patch also isn't in there, I will probably just move those two in some PR in the future.

(I will probably redo #264326 soon-ish)
