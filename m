From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsi686Linux.vpl-gpu-rt
Date: Mon, 25 Nov 2024 19:45:39 +0000
Message-ID: <359086.c2498892077@nixpkgs.nixlore.dev>
In-Reply-To: <359086@nixpkgs.nixlore.dev>
References: <359086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359086#issuecomment-2498892077
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Operating System:**
> - Linux x86-64 fully supported
> - Linux x86 only build

Based on Intel's README it's supposed to build fine. I'll have to look at why `contrib/` is being compiled.
