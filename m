From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: Support remote databases
Date: Wed, 15 Jan 2025 18:38:20 +0000
Message-ID: <368137.r2553615326@nixpkgs.nixlore.dev>
In-Reply-To: <368137@nixpkgs.nixlore.dev>
References: <368137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368137#pullrequestreview-2553615326
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> If the option is not sec, aka no private networking, then it is open to connect via TCP to other things.

Right but that's not the stated intention. Currently, networking doesn't appear to be restricted at all, so what this really does is add hardening?

It's extremely confusing. The intention should be re-stated and explained in the commit message to remove this confusion. 

> yeah and none local DBs are done via networking.

The correct hardening to apply would be to block networking entirely then.
