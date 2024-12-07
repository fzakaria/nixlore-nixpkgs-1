From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: restrict media filesystem permissions
Date: Sat, 07 Dec 2024 05:48:20 +0000
Message-ID: <361627.c2524951587@nixpkgs.nixlore.dev>
In-Reply-To: <361627@nixpkgs.nixlore.dev>
References: <361627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361627#issuecomment-2524951587
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> will it fix up existing installations?

I don't think we should mess with existing installations. What if someone manually adjusted the permissions?
Maybe just add a changelog entry?
EDIT: Actually, this is probably fine. But let's hear the opinion of the other Immich maintainers.
