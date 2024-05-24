From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `image.repart` is not reproducible
Date: Fri, 24 May 2024 23:32:23 +0000
Message-ID: <286969.c2130512649@nixpkgs.nixlore.dev>
In-Reply-To: <286969@nixpkgs.nixlore.dev>
References: <286969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286969#issuecomment-2130512649
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MatthewCroughan : the issues are related but not exactly the same. https://github.com/NixOS/nixpkgs/issues/311978 happens because user namespaces are broken inside qemu, which is definitely an upstream bug. 

It would be nice if there was a way to not use namespaces here. There is the `--image` flag for systemd-repart, but not exactly sure how it works
