From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_nvcc: remove trailing escape
Date: Mon, 12 May 2025 21:30:35 +0000
Message-ID: <406575.c2874193641@nixpkgs.nixlore.dev>
In-Reply-To: <406575@nixpkgs.nixlore.dev>
References: <406575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406575#issuecomment-2874193641
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Codeowners check fails with:
```
==> Executing Valid Owner Checker (10.361303771s)
    [err] line 307: User "@ehmry" is not a member of the organization "NixOS" or has no access to repository "nixpkgs"
```
but this is obviously unrelated.
