From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_scx: init at 6.10
Date: Tue, 30 Jul 2024 07:47:56 +0000
Message-ID: <331014.c2257696292@nixpkgs.nixlore.dev>
In-Reply-To: <331014@nixpkgs.nixlore.dev>
References: <331014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331014#issuecomment-2257696292
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sched-ext` is a promising upcoming linux-kernel feature that's probably going to be merged in next two or three linux-releases. (It was submitted for this `linux-next` cycle, but ultimately got stalled)

Adding a kernel with the patchset applied will let us test the upcoming changes and prepare for the actual release.
