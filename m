From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.waste_collection_schedule: init at 1.44.0
Date: Wed, 13 Dec 2023 12:10:45 +0000
Message-ID: <273717.c1853802556@nixpkgs.nixlore.dev>
In-Reply-To: <273717@nixpkgs.nixlore.dev>
References: <273717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273717#issuecomment-1853802556
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the style changes, is that to bring it in line with RFC166?

It is the style we use for python packages. I try not to care about it for custom-components, they are leaf packages outside the python package set after all.

RFC166 will be applied in bulk to nixpkgs at some point down the road, not sure what its style will be yet.
