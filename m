From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Fix libGL.so.1 access for 3d acceleration
Date: Wed, 09 Jul 2025 09:06:20 +0000
Message-ID: <409005.c3051799138@nixpkgs.nixlore.dev>
In-Reply-To: <409005@nixpkgs.nixlore.dev>
References: <409005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409005#issuecomment-3051799138
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know whether hard-coding the libGL path or adding the libGL path to LD_LIBRARY_PATH is better. But applying [this](https://github.com/NixOS/nixpkgs/issues/382233#issuecomment-2888150127), I successfully solved the problem of the Windows 7 guest being unable to open Aero.

Exactly. I had linked to this very same comment in this PR here (see [above](https://github.com/NixOS/nixpkgs/pull/409005#discussion_r2097527416)) and explained why I decided for one and not the other approach (spoiler: consistency).
