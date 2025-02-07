From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11] xonsh: 0.18.4 -> 0.19.1
Date: Fri, 07 Feb 2025 12:00:41 +0000
Message-ID: <379875.c2642734751@nixpkgs.nixlore.dev>
In-Reply-To: <379875@nixpkgs.nixlore.dev>
References: <379875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379875#issuecomment-2642734751
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please cherry-pick this commit too?
> 
> [b092a52](https://github.com/NixOS/nixpkgs/commit/b092a528f30f25e78acfa9dc459912bb8c8ca41f)

It doesn't build after cherry-picking this commit, because https://github.com/NixOS/nixpkgs/pull/370869 is not backported.
