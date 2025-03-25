From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages_12: 12.4 -> 12.8
Date: Tue, 25 Mar 2025 16:11:45 +0000
Message-ID: <390885.c2751795440@nixpkgs.nixlore.dev>
In-Reply-To: <390885@nixpkgs.nixlore.dev>
References: <390885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390885#issuecomment-2751795440
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > blocker for other work such as fixing mistral-rs.
> 
> 
> 
> The [`torch` bump](https://github.com/NixOS/nixpkgs/pull/377785) too I think (although this is not the only blocker for that).

Not torch. It builds with older CUDA with no issues.
