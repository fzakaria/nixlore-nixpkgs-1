From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: apply patches for CVE-2022-48174, CVE-2023-42366, CVE-2023-42363, CVE-2023-42364 and CVE-2023-42365
Date: Sat, 17 Aug 2024 14:48:11 +0000
Message-ID: <334899.c2294880514@nixpkgs.nixlore.dev>
In-Reply-To: <334899@nixpkgs.nixlore.dev>
References: <334899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334899#issuecomment-2294880514
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built `pkgsMusl`, `pkgsStatic`, `pkgsCross.aarch64-multiplatform`, `pkgsLLVM`, `pkgsi686Linux` variants on nixos x86_64 without problems.

Cherry-picked tests from #151035 which pass for me. Should perhaps tidy up that branch, musl has something odd going on with the `date` timezone test though.
