From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: Fix withSecure regression
Date: Mon, 04 Nov 2024 16:28:14 +0000
Message-ID: <352298.c2455162460@nixpkgs.nixlore.dev>
In-Reply-To: <352298@nixpkgs.nixlore.dev>
References: <352298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352298#issuecomment-2455162460
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like `darwin.file_cmds` depends on `less`, and causes massive rebuild, @reckenrode anything we can do to avoid this?

Looks like this was moved to staging, which is what my recommendation would have been. I don’t know why ofborg thinks there are so few Darwin rebuilds if it will rebuild all of `haskellPackages`.
