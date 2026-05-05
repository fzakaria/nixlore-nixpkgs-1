From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/containers: mtu setting for veths
Date: Tue, 05 May 2026 16:01:18 +0000
Message-ID: <406339.c4380942635@nixpkgs.nixlore.dev>
In-Reply-To: <406339@nixpkgs.nixlore.dev>
References: <406339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406339#issuecomment-4380942635
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the merge conflict with #462775.
Please note also that there has only been a single conflict despite the changes being very similar and there being multiple places that I think they should conflict with one another.
I have not dug further into this and I am not planning to.

Tests are still passing by the way (also fixed one of the additional checks, no substantial change, just a typo).
