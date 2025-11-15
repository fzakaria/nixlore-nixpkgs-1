From: "LucasFA" <LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ithc: unstable-2022-06-07 -> 0-unstable-2025-05-27
Date: Sat, 15 Nov 2025 17:09:36 +0000
Message-ID: <409130.c3536681868@nixpkgs.nixlore.dev>
In-Reply-To: <409130@nixpkgs.nixlore.dev>
References: <409130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409130#issuecomment-3536681868
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I had originally messed up the  date of the version, somehow.

Builds starting at kernel version 6.15 would have been broken. Incorporate the appropiate commit.
Updated with `maintainers/scripts/update.nix`

Updated git commit message:

    ithc: unstable-2022-06-07 -> 0-unstable-2025-05-27

    Changelog:
    https://github.com/quo/ithc-linux/compare/5af2a2213d2f3d944b19ec7ccdb96f16d56adddb...6d53c9c21797df5da975bd27db22bd89ee0cead3

    Notably, the following commits purportedly fixes broken builds for
    kernel >= 6.10 (until 6.15) and kernels >= 6.15, respectively
    https://github.com/quo/ithc-linux/commit/42057e411420831e925892a642e9b23bef974869
    https://github.com/quo/ithc-linux/commit/6d53c9c21797df5da975bd27db22bd89ee0cead3

    Reverts https://github.com/NixOS/nixpkgs/pull/409131
