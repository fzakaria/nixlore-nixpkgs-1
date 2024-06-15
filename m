From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: vulkan is not an allowed implementation
Date: Sat, 15 Jun 2024 19:47:54 +0000
Message-ID: <320030.c2170602009@nixpkgs.nixlore.dev>
In-Reply-To: <320030@nixpkgs.nixlore.dev>
References: <320030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320030#issuecomment-2170602009
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not particularly sold on adding that patch.

It looks like it could be part of M127 (if the revert is reverted again).
And M127 is scheduled for 2024-07-23, so not too far away (~5 weeks).

So I would rather wait for M127 instead.
