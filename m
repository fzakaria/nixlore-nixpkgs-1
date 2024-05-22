From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furmark: init at 2.3.0.0
Date: Wed, 22 May 2024 08:18:06 +0000
Message-ID: <290458.c2124159866@nixpkgs.nixlore.dev>
In-Reply-To: <290458@nixpkgs.nixlore.dev>
References: <290458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290458#issuecomment-2124159866
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have a native aarch64 device to test on, though I tried with binfmt and it segfaults at runtime
> 
> ```
> non-existent Revision: Could not determine Pi model
> zsh: segmentation fault (core dumped)  result/bin/FurMark_GUI
> ```
> 
> Do you have such a device to test this on to confirm that it works?

I don't.
Also I didn't have much success running even cli apps using binfmt beforr. I wonder if that segfault is caused by emulation or if furmark runs only on rpi 😐
