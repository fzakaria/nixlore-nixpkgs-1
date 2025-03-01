From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uwsm: stop propagating wrapped tools
Date: Sat, 01 Mar 2025 16:55:04 +0000
Message-ID: <385933.c2692317248@nixpkgs.nixlore.dev>
In-Reply-To: <385933@nixpkgs.nixlore.dev>
References: <385933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385933#issuecomment-2692317248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But as currently uwsm is a leaf package, this shouldn't even be a concern.

I would recommend to inherit the python to passthru if that is ever required.
