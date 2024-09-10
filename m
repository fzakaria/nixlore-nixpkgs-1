From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages: add qtwayland to ensure wayland platform support
Date: Tue, 10 Sep 2024 15:15:03 +0000
Message-ID: <341028.c2341217712@nixpkgs.nixlore.dev>
In-Reply-To: <341028@nixpkgs.nixlore.dev>
References: <341028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341028#issuecomment-2341217712
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would this be picking the wrong setup hook?

If I knew the answer to "why"/"how", I'd simply fix it and we wouldn't be having this discussion.
All I can observe is that it happens, without knowing the cause, and it took me hours to even figure that part out.

After searching around a bit, it seems that someone else has observed this as well (https://github.com/NixOS/nixpkgs/issues/269756#issuecomment-1837976928) and they've tried to fix in qt5 here: #267311
