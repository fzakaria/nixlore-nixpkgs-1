From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: fix cross compliation by patching protobuf
Date: Sat, 14 Jun 2025 17:17:32 +0000
Message-ID: <415591.c2972891508@nixpkgs.nixlore.dev>
In-Reply-To: <415591@nixpkgs.nixlore.dev>
References: <415591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415591#issuecomment-2972891508
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should I add this patch for all protobuf versions < 29?

I thought that will be hard to do/test so I only overrode it for opencv (which was the package I intended to fix)

EDIT: added it to all versions 21 - 28
