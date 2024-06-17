From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jax: 0.4.28 -> 0.4.29
Date: Mon, 17 Jun 2024 15:43:12 +0000
Message-ID: <320120.c2173749030@nixpkgs.nixlore.dev>
In-Reply-To: <320120@nixpkgs.nixlore.dev>
References: <320120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320120#issuecomment-2173749030
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm we have `passthru.skipBulkUpdate = true;` set on this package. why is @r-ryantm still attempting auto-updates?
