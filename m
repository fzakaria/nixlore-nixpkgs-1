From: "QF0xB" <QF0xB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: default to Valkey
Date: Fri, 21 Mar 2025 00:12:04 +0000
Message-ID: <391514.c2741926607@nixpkgs.nixlore.dev>
In-Reply-To: <391514@nixpkgs.nixlore.dev>
References: <391514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391514#issuecomment-2741926607
X-GitHub-Login: QF0xB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we also rename the module?
> 
> Would make the switch a lot clearer and considering redis-the-company has been going after client libraries, maybe it's better not having their trademark in our code when it enables "a completely different thing" (from redis inc. POV)

Agreed, 

Changing the name would be necessary. And maybe changing the description of the enableOption to "Valkey, a redis fork," to keep searchability
