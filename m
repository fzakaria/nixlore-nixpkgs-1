From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: change various flags to allow x64 darwin to default to sdk 11.0 when ready
Date: Thu, 19 Sep 2024 22:17:26 +0000
Message-ID: <324155.c2362297603@nixpkgs.nixlore.dev>
In-Reply-To: <324155@nixpkgs.nixlore.dev>
References: <324155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324155#issuecomment-2362297603
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`armv7a-darwin` is not a platform that has ever been supported or that really makes much sense beyond unsupported iPhones. You should probably use something more like Nixpkgs’ `lib.systems.flakeExposed` list.
