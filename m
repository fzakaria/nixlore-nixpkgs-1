From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/containers: mtu setting for veths
Date: Fri, 30 May 2025 14:19:49 +0000
Message-ID: <406339.c2922531846@nixpkgs.nixlore.dev>
In-Reply-To: <406339@nixpkgs.nixlore.dev>
References: <406339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406339#issuecomment-2922531846
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side note, this has been running in my prod environment for a while now, both the "vanilla" variant (i.e. no MTU set in the config) as well as an actual MTU (9000 in my case), and I haven't had any issues with it, but my setups are all rather streamlined (still cursed though), so I may have missed something unexpected somewhere.
