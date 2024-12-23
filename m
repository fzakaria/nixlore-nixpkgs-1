From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/librenms: enable optimizations and view-cache
Date: Mon, 23 Dec 2024 16:27:47 +0000
Message-ID: <367679.c2559988336@nixpkgs.nixlore.dev>
In-Reply-To: <367679@nixpkgs.nixlore.dev>
References: <367679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367679#issuecomment-2559988336
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And yes, with this module changes, the optimizations and view cache will only be applied on the next package update. But IMO that's enough since this is not a really important change and a special edge case in the setup script is not necessary for this.
