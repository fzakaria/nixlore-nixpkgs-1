From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Thu, 18 Jan 2024 14:10:20 +0000
Message-ID: <281576.rc1457496009@nixpkgs.nixlore.dev>
In-Reply-To: <281576.patch.63746cac08fe@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev> <281576.patch.63746cac08fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#discussion_r1457496009
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-add-cuda-compat-runpath.sh b/pkgs/development/cuda-modules/setup-hooks/auto-add-cuda-compat-runpath.sh

I won't bother you with splitting the commits, but at least one nit: `${attribute(s)}: ${description of the chnage}` in the commit message would be nice
