From: "simonhollingshead" <simonhollingshead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: unstable-2023-04-29 -> 0.11.8
Date: Sun, 21 Jan 2024 08:00:37 +0000
Message-ID: <282462.c1902546953@nixpkgs.nixlore.dev>
In-Reply-To: <282462@nixpkgs.nixlore.dev>
References: <282462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282462#issuecomment-1902546953
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @ofborg eval
> 
> in order to have access to ofborg you need to be added to nixpkgs maintainers group
> 
> https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer
> 
> once PR is merged there will be automatic invitation sent out

I'm not sure if I lucked into it working or not, but that actually did kick off ofborg again.  There was a flake in a test, and after sending that, the failing check started running again.
