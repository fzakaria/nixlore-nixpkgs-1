From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: install libraries with correct sonames
Date: Sun, 22 Sep 2024 17:23:03 +0000
Message-ID: <343706.c2366881933@nixpkgs.nixlore.dev>
In-Reply-To: <343706@nixpkgs.nixlore.dev>
References: <343706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343706#issuecomment-2366881933
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh wait no that's still wrong because it doesn't cover libraries that have filename = soname.
