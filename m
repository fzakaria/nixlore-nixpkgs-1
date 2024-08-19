From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] busybox: apply patches for CVE-2022-48174, CVE-2023-42366, CVE-2023-42363, CVE-2023-42364 and CVE-2023-42365
Date: Mon, 19 Aug 2024 08:47:01 +0000
Message-ID: <335388.c2296016409@nixpkgs.nixlore.dev>
In-Reply-To: <335388@nixpkgs.nixlore.dev>
References: <335388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335388#issuecomment-2296016409
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked that the discussed test looks OK here
```
nix build -f. nixosTests.networking.scripted.dhcpSimple --rebuild
```
I tried about 6 times.
