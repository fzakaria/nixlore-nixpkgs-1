From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.135.0 -> 1.135.3
Date: Fri, 20 Jun 2025 19:11:16 +0000
Message-ID: <418220.c2992574046@nixpkgs.nixlore.dev>
In-Reply-To: <418220@nixpkgs.nixlore.dev>
References: <418220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418220#issuecomment-2992574046
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging this breaks setups with a database name other than "immich": https://github.com/immich-app/immich/issues/19374
Does anyone have that use case?

EDIT: 1.135.3 fixes this
