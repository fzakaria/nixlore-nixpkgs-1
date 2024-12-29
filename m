From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fs: re-add setuptools
Date: Sun, 29 Dec 2024 23:16:04 +0000
Message-ID: <368857.c2564863440@nixpkgs.nixlore.dev>
In-Reply-To: <368857@nixpkgs.nixlore.dev>
References: <368857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368857#issuecomment-2564863440
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the discussion thread https://github.com/NixOS/nixpkgs/pull/349608#discussion_r1898840504, it seems like the issue would only be shown when building some dependent packages (reverse dependencies). How about adding one of them to this package's `passthru.tests`?
