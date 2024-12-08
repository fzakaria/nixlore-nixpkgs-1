From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: Fix check on darwin with CGO_ENABLED=0
Date: Sun, 08 Dec 2024 08:49:52 +0000
Message-ID: <363041.c2525544664@nixpkgs.nixlore.dev>
In-Reply-To: <363041@nixpkgs.nixlore.dev>
References: <363041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363041#issuecomment-2525544664
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream switched from netcgo to netgo last year: https://github.com/derailed/k9s/commit/fd2cfd4ef21c0e99bda64d92d8ac4b5d14860159

However, we switched from netgo to netcgo this September: https://github.com/NixOS/nixpkgs/pull/329114/files
