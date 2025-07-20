From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_111{,-bin}: 1.11.5 -> 1.11.6
Date: Sun, 20 Jul 2025 18:33:21 +0000
Message-ID: <424505.c3094695653@nixpkgs.nixlore.dev>
In-Reply-To: <424505@nixpkgs.nixlore.dev>
References: <424505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424505#issuecomment-3094695653
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does changing the linked-to line 74 to `JULIA_CPU_TARGET=generic` achieve that? If yes, this doesn't fix the build, it fails in the same way.
In case it might be relevant: my CPU is an AMD Ryzen 5 9600X.
