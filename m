From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wlock: init
Date: Sat, 15 Mar 2025 23:45:24 +0000
Message-ID: <390070.c2727061240@nixpkgs.nixlore.dev>
In-Reply-To: <390070@nixpkgs.nixlore.dev>
References: <390070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390070#issuecomment-2727061240
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well yes. You would need to enable the module instead of running the package directly.

Regular packages can't have suid binaries
