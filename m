From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron_29: 29.3.0 -> 29.3.2; electron_30: init at 30.0.2
Date: Sun, 05 May 2024 15:06:22 +0000
Message-ID: <309041.c2094844146@nixpkgs.nixlore.dev>
In-Reply-To: <309041@nixpkgs.nixlore.dev>
References: <309041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309041#issuecomment-2094844146
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `electron_30` being based on `124.0.6367.91`, I worry that we run into #306010 again.

Have you tried running `electron_30` under wayland by any chance?

We might need to revert 6a7a561360b5593e70a8f8ab72393b13fb83dc8a for this to work.
