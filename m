From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sway: disable enableRealtime by default and remove nonworking patch
Date: Wed, 08 Nov 2023 00:05:43 +0000
Message-ID: <265358.c1800583737@nixpkgs.nixlore.dev>
In-Reply-To: <265358@nixpkgs.nixlore.dev>
References: <265358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265358#issuecomment-1800583737
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Wouldn't sway using rtkit fix the issues?
> 
> They didn't like the idea of having dbus in sway, search for original PR for adding cap_sys_nice support in sway.

For the interested
https://github.com/swaywm/sway/pull/6994
https://github.com/swaywm/sway/pull/6992
