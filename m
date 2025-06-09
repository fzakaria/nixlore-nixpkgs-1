From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinchflat: use a static user
Date: Mon, 09 Jun 2025 15:37:56 +0000
Message-ID: <415304.c2956161859@nixpkgs.nixlore.dev>
In-Reply-To: <415304@nixpkgs.nixlore.dev>
References: <415304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415304#issuecomment-2956161859
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does the uid/gid have to be fixed? Nixos will pick uid/gid upon creation and persist them per host
