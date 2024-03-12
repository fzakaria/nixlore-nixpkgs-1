From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add `mingw` support
Date: Tue, 12 Mar 2024 20:39:36 +0000
Message-ID: <295344.c1992537933@nixpkgs.nixlore.dev>
In-Reply-To: <295344@nixpkgs.nixlore.dev>
References: <295344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295344#issuecomment-1992537933
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I believe the missing dlls is what is causing ffmpeg to fail for mingwW64 but succeed for mingw32.
> 
> Could you set meta.broken accordingly?

Done
