From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Wed, 24 Jul 2024 14:10:24 +0000
Message-ID: <318226.rc1689895444@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1689000052@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1689000052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1689895444
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh

> I opted to revert it and go the setup-hook route as changing the cmake behavior

I concur, we're looking to change the way cmake composes with other libraries and tools in Nixpkgs, not the normal "impure" workflows

> nixpkgs will move lib64 to lib

I think this is already happening, just not in a centralized way

> should just be installing things into lib.

👍🏻
