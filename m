From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.torch[-bin]: 2.5.1 -> 2.6.0
Date: Sat, 29 Mar 2025 22:07:13 +0000
Message-ID: <377785.c2764260599@nixpkgs.nixlore.dev>
In-Reply-To: <377785@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785#issuecomment-2764260599
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changed the base branch to `staging` for two reasons:
> 
>     * the number of rebuilds was 500+ anyway
> 
>     * we will pull-in the ROCm changes in [rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages #367695](https://github.com/NixOS/nixpkgs/pull/367695) and can test this PR with them

I have no strong opinion, but I am leaning toward targeting `master`.
The number of rebuilds is high but not too high for `master`. We have merged all torch updates in the past to `master`.
Also, Getting the bump working for main platforms. We can worry about ROCm later (isn't it currently broken anyway?).

If you really want to target `staging,` I won't oppose it anymore. You are the one helping me the most with this bump!
