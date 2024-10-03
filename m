From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jbigkit: add Archlinux patches, build shared object, set broken on Darwin
Date: Thu, 03 Oct 2024 12:47:06 +0000
Message-ID: <345659.c2391333914@nixpkgs.nixlore.dev>
In-Reply-To: <345659@nixpkgs.nixlore.dev>
References: <345659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345659#issuecomment-2391333914
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It only requires conditionalizing the filename and compiler flags for the shared library based on platform. I can do it at some point, but I’m just confused what the problem is with dropping the first two Arch packages that contain the build system changes that will break Darwin while keeping the rest for now, since landing the security updates should take priority.

Those build patches are necessary for #344875, which is currently a work in progress, to be possible.
