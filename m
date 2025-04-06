From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add `nostrictaliasing` hardening flag support
Date: Sun, 06 Apr 2025 20:55:02 +0000
Message-ID: <396541.c2781661118@nixpkgs.nixlore.dev>
In-Reply-To: <396541@nixpkgs.nixlore.dev>
References: <396541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396541#issuecomment-2781661118
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the idea is that most projects that rely on incorrect aliasing assumptions don't _realize_ they're relying on incorrect aliasing assumptions. But modern compilers assume that all projects are following the standard to the letter, and so there exists the possibility for quiet miscompilation when they accidentally don't.
