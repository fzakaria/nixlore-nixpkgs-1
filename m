From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonvpn-cli: Fix
Date: Sun, 26 Jan 2025 19:14:57 +0000
Message-ID: <376758.c2614554087@nixpkgs.nixlore.dev>
In-Reply-To: <376758@nixpkgs.nixlore.dev>
References: <376758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376758#issuecomment-2614554087
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks Artturin!


> Otherwise, this package seems no longer maintained and it should be removed in a future release. The homepage is a dead link and there is already a protonvpn-cli 2 package.

Just to clarify, yes, this version of the client is no longer maintained by Proton, but it still works and has features the newer version of the client hasn't - such as full CLI support - which still makes it relevant unfortunately. CLI support for the v2 client is somewhere on the roadmap but until it's done, I'd vote for this package to be kept in the repos unless it stops working completely. To my knowledge there is currently no plan to hard-block the client and afaik the APIs are still compatible.
