From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-comp: remove useXWayland option
Date: Sun, 06 Apr 2025 13:49:35 +0000
Message-ID: <395817.c2781434235@nixpkgs.nixlore.dev>
In-Reply-To: <395817@nixpkgs.nixlore.dev>
References: <395817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395817#issuecomment-2781434235
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we're going to prioritise XWayland support on non-NixOS distributions which would already require hacks to make the desktop environment usable over making the desktop environment usable to the vast majority of NixOS users since they likely don't have the resources to compile it locally?

You don't even need the wrapper for COSMIC to work, all it would do is enforce that XWayland is available which in all likelihood is the case for non-NixOS anyway.
