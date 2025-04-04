From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-comp: remove useXWayland option
Date: Fri, 04 Apr 2025 09:59:33 +0000
Message-ID: <395817.c2778161780@nixpkgs.nixlore.dev>
In-Reply-To: <395817@nixpkgs.nixlore.dev>
References: <395817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395817#issuecomment-2778161780
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you explain in more detail what that means?

https://github.com/NixOS/nixpkgs/blob/6d555f5b436053c328f3b5f497bdc7292b0bd732/pkgs/by-name/co/cosmic-comp/package.nix#L62-L64

adds XWayland paths to the wrapper if `useXWayland` is `true`, so disabling the override just causes less paths to be added to the wrapper.

In practice, XWayland works even without it being in the wrapper path, so I'm not sure why this option is even needed.
