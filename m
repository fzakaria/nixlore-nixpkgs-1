From: "muggenhor" <muggenhor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netboot: only install syslinux on platforms where it's available
Date: Wed, 22 May 2024 12:24:43 +0000
Message-ID: <313405.c2124664850@nixpkgs.nixlore.dev>
In-Reply-To: <313405@nixpkgs.nixlore.dev>
References: <313405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313405#issuecomment-2124664850
X-GitHub-Login: muggenhor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we use `availableOn` and manage the platforms list in the syslinux package entirely?

I was unaware of that function. That looks like an even better approach, I'll use it instead. Thanks!
