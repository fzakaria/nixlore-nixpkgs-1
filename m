From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.libc: init at 20.0.0-unstable-2024-12-08
Date: Thu, 19 Dec 2024 09:23:25 +0000
Message-ID: <363449.c2553172038@nixpkgs.nixlore.dev>
In-Reply-To: <363449@nixpkgs.nixlore.dev>
References: <363449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363449#issuecomment-2553172038
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LLVM libc doesn't implement every libc function yet so overlay mode is a compromise which it overlays on top the existing libc.

Got it.  In that case,  we should probably support both in libcCrossChooser, so people can easily switch between them, right?  The reason this looked wrong to me at the start was that there was no way to really use one of them.
