From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: disable vulkan by default
Date: Tue, 07 Nov 2023 21:41:02 +0000
Message-ID: <264839.c1800212119@nixpkgs.nixlore.dev>
In-Reply-To: <264839@nixpkgs.nixlore.dev>
References: <264839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264839#issuecomment-1800212119
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be good to know if this is a Qt bug, a problem in Nixpkgs, or something else, though.

Indeed, it'd be nice if one of the affected users could test a similar configuration outside of Nix, just to see if it is a genuine graphics driver bug, or something more subtle within nixpkgs itself. Seeing as it doesn't affect me, an Nvidia user, I lean toward it being a driver bug, but I could be wrong.
