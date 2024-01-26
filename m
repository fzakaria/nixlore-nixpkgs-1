From: "YHNdnzj" <YHNdnzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hibernation not being automatic using a swap file
Date: Fri, 26 Jan 2024 12:10:18 +0000
Message-ID: <276374.c1911974416@nixpkgs.nixlore.dev>
In-Reply-To: <276374@nixpkgs.nixlore.dev>
References: <276374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276374#issuecomment-1911974416
X-GitHub-Login: YHNdnzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC NixOS uses a different build of systemd that doesn't come with EFI support in initrd. So automatic resuming may not work.

I'm not a NixOS user, so I'd suggest going to distro maintainers for help.
