From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 8.6.0 -> 8.7.1
Date: Wed, 03 Apr 2024 19:06:58 +0000
Message-ID: <299580.c2035379342@nixpkgs.nixlore.dev>
In-Reply-To: <299580@nixpkgs.nixlore.dev>
References: <299580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299580#issuecomment-2035379342
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to ensure we don't break `withRustls` I suggest you add a target to `passthru.tests` that builds covers this.

Come to think, it doesn't look like we have any passthru targets for alternative tls implementations.
