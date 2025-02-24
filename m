From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iosched: init module
Date: Mon, 24 Feb 2025 13:30:23 +0000
Message-ID: <318600.r2637101811@nixpkgs.nixlore.dev>
In-Reply-To: <318600@nixpkgs.nixlore.dev>
References: <318600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318600#pullrequestreview-2637101811
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is something I think NixOS needs.

The diff LGTM and is very high quality I might add.

Could you go into detail what testing you have done on this? A NixOS test would also be amazing but not required.

One thing I was a little unsure of was that we build bfq as a module and don't load it by default but the kernel appears to just load the module when bfq is asked for.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
