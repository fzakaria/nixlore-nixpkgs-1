From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rebuildable system & appliance
Date: Sun, 29 Oct 2023 06:59:18 +0000
Message-ID: <263462.c1784016633@nixpkgs.nixlore.dev>
In-Reply-To: <263462@nixpkgs.nixlore.dev>
References: <263462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263462#issuecomment-1784016633
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixos-rebuild` should probably detect

I feel like `nixos-rebuild`, in the state it is currently in, is saturated with all sorts of complexity.
`switch-to-configuration: No such file or directory` doesn't seem all that bad for this rather specialized use case.

I would love to have such a check after `nixos-rebuild` is refactored, but until then, let's keep it simple.
