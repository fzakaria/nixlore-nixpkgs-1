From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix.settings.system-features cannot be appended to while keeping the default values
Date: Thu, 06 Feb 2025 23:23:45 +0000
Message-ID: <379764.c2641340094@nixpkgs.nixlore.dev>
In-Reply-To: <379764@nixpkgs.nixlore.dev>
References: <379764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379764#issuecomment-2641340094
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with removing lib.mkDefault

I'm not sure that that's a good solution either. That leaves no way to remove _any_ defaults, but there's no guarantee that a system actually supports KVM or any of the other default features.
