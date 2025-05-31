From: "Tenshou170" <Tenshou170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] waydroid-helper: fix dependencies and `WrapperArgs` issues
Date: Sat, 31 May 2025 05:21:00 +0000
Message-ID: <412027.c2924324857@nixpkgs.nixlore.dev>
In-Reply-To: <412027@nixpkgs.nixlore.dev>
References: <412027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412027#issuecomment-2924324857
X-GitHub-Login: Tenshou170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unixutils.xxd should also be added as a dependency. I'm not sure what others are needed as tinybox seems to cover a lot of the dependency issues.

Having vim or vim-full installed in the system _should_ solve the xxd error, but I'll try to look into it to whether it needs to be added or not.
