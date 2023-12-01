From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liberasurecode: ignore strict prototypes on clang; fix darwin
Date: Fri, 01 Dec 2023 01:25:43 +0000
Message-ID: <270137.c1835253997@nixpkgs.nixlore.dev>
In-Reply-To: <270137@nixpkgs.nixlore.dev>
References: <270137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270137#issuecomment-1835253997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can not file an issue at [openstack/liberasurecode](https://github.com/openstack/liberasurecode)

This is just a mirror, you need to go through their gerrit.

Also instead of chasing warnings, we should just disable werror.

Please test #271335
