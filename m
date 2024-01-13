From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nebula: default to port 0 for hosts other than lighthouse/relay
Date: Sat, 13 Jan 2024 23:35:20 +0000
Message-ID: <280836.c1890794538@nixpkgs.nixlore.dev>
In-Reply-To: <280836@nixpkgs.nixlore.dev>
References: <280836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280836#issuecomment-1890794538
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests pass even without #279826 merged but that will probably remove edgecases that this change may hit.
