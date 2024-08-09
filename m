From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: add amf support
Date: Fri, 09 Aug 2024 05:28:05 +0000
Message-ID: <300764.c2277178367@nixpkgs.nixlore.dev>
In-Reply-To: <300764@nixpkgs.nixlore.dev>
References: <300764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300764#issuecomment-2277178367
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Removed the `-amdgpu-pro` part of the package name, as the package also works with the open-source driver.
> 
> What exactly do you mean by that? `amdenc` is evidently a closed-source driver.

That it also works together with the open-source AMD driver and not just the closed source one.

And i don't want to give the impression that it can only be used together with the closed source driver.
