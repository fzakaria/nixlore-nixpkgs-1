From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.torch[-bin]: 2.5.1 -> 2.6.0
Date: Sat, 29 Mar 2025 22:03:41 +0000
Message-ID: <377785.c2764259397@nixpkgs.nixlore.dev>
In-Reply-To: <377785@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785#issuecomment-2764259397
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed the base branch to `staging` for two reasons:
- the number of rebuilds on linux of this PR was 500+ anyway
- we will pull-in the ROCm changes in https://github.com/NixOS/nixpkgs/pull/367695 and can test this PR with them
