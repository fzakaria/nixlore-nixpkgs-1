From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: init {types.attrsWith}
Date: Tue, 03 Dec 2024 08:47:11 +0000
Message-ID: <354738.c2513889964@nixpkgs.nixlore.dev>
In-Reply-To: <354738@nixpkgs.nixlore.dev>
References: <354738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354738#issuecomment-2513889964
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil @K900 Please just remove the failing test line. It was only there for testing the "nice" deprecation message. But it seems the test framework cannot handle that yet.

I would need to first fix the test framework. Which is a bit more work. 

I am not sure what the convention is for reverting a revert but i opened up this one:
 
https://github.com/NixOS/nixpkgs/pull/361391
