From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/yazi: support plugins and flavors
Date: Sun, 07 Apr 2024 15:19:15 +0000
Message-ID: <295846.c2041503197@nixpkgs.nixlore.dev>
In-Reply-To: <295846@nixpkgs.nixlore.dev>
References: <295846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295846#issuecomment-2041503197
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find a stupid problem. In fact I don't use the wrapper at all because I don't use those tools in the annoying wrapper. If I use the wrapper I have to set all of them to false. If the config is added to the wrapper I have to use the wrapper. This provide no benefits to me. So I add another option to disable all of them.
