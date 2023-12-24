From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.openllm-core: 0.4.22 -> 0.4.41
Date: Sun, 24 Dec 2023 05:21:54 +0000
Message-ID: <276308.c1868435761@nixpkgs.nixlore.dev>
In-Reply-To: <276308@nixpkgs.nixlore.dev>
References: <276308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276308#issuecomment-1868435761
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just for information, I've had a look at the bitsandbyte fix and it seems it's failing on not finding ptxas which is a part of cuda. Since by default the package builds for cpu only, I wasn't sure exactly what the fix would be.
