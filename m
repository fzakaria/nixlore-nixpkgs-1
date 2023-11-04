From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sway: disable enableRealtime by default and remove nonworking patch
Date: Sat, 04 Nov 2023 16:34:53 +0000
Message-ID: <265358.c1793490582@nixpkgs.nixlore.dev>
In-Reply-To: <265358@nixpkgs.nixlore.dev>
References: <265358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265358#issuecomment-1793490582
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In my opinion the Wiki is a bad place to document those things because it is less discoverable.
> 
> It would also be fine in the Nixpkgs or NixOS manual.

Ok, closed my other PR.

I think we can add the `security.pam.loginLimits` alternative to the description of this option then (like someone said above). I don't think this is the best option, but at least it should be discoverable and clear.
