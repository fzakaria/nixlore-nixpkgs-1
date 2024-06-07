From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixDarwinDylibNames: fix error message output
Date: Fri, 07 Jun 2024 16:48:20 +0000
Message-ID: <273850.r2104996547@nixpkgs.nixlore.dev>
In-Reply-To: <273850@nixpkgs.nixlore.dev>
References: <273850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273850#pullrequestreview-2104996547
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

I still think it might be useful to skip only non Mach-O binaries but OTOH failing loudly like this might point out non Mach-O binaries that somehow snuck in.

Reviewed-by: toonn <toonn@users.noreply.github.com>
