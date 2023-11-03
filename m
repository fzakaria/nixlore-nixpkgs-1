From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Fri, 03 Nov 2023 21:22:58 +0000
Message-ID: <263048.r1713548963@nixpkgs.nixlore.dev>
In-Reply-To: <263048@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#pullrequestreview-1713548963
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you @Madouura!

EDIT 2023-11-06: Also I just successfully finished running

```bash
$ nom build github:NixOS/nixpkgs/114ab5193b48145bf7af8f5305b0093ad2f9c30d#python3Packages.torchWithRocm
...
torch> Check whether the following modules can be imported: torch
┏━ Dependency Graph:
┃    ┌─ ✔︎ openai-triton-llvm-14.0.6-f28c006a5895 ⏱︎ 11m27s
┃ ┌─ ✔︎ python3.11-triton-2.0.0 ⏱︎ 1m32s
┃ ✔︎ python3.11-torch-2.0.1 ⏱︎ 1h36m33s
┣━━━ Builds          
┗━ ∑︎ ⏵︎ 0 │ ✔︎ 3 │ ⏳︎ 0 │ Finished at 20:50:02 after 1h49m37s
~ via 🌙 via 🐍 v3.11.5 took 1h49m41s
```

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
