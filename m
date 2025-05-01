From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: fix building on aarch64-linux
Date: Thu, 01 May 2025 20:33:57 +0000
Message-ID: <403424.c2845714499@nixpkgs.nixlore.dev>
In-Reply-To: <403424@nixpkgs.nixlore.dev>
References: <403424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403424#issuecomment-2845714499
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Older versions still experience this so `&&` wouldn't make it apply to 1.11 that's used by cantor.
