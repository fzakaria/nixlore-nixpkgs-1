From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copilot-language-server: refactor to use GitHub release
Date: Mon, 10 Mar 2025 00:06:50 +0000
Message-ID: <388201.c2709148270@nixpkgs.nixlore.dev>
In-Reply-To: <388201@nixpkgs.nixlore.dev>
References: <388201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388201#issuecomment-2709148270
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails on `aarch64-linux` with:
> 
> ```
> Running phase: installPhase
> install: cannot stat 'linux-arm64/copilot-language-server': No such file or directory
> ```
> 
> Are you sure it is available for this platform?

You are right! They enabled Linux arm64 builds with `1.277.0`.
![image](https://github.com/user-attachments/assets/305c37ab-ccb2-4fae-9b9c-2da0da91e871)

Bumping to the newest version would fix this. Should this be done in a separate commit, or can it be done in the same commit as the refactor?
