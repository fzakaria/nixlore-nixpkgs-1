From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hiawatha: 10.11 -> 11.5
Date: Wed, 12 Jun 2024 22:23:12 +0000
Message-ID: <282936.c2163997841@nixpkgs.nixlore.dev>
In-Reply-To: <282936@nixpkgs.nixlore.dev>
References: <282936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282936#issuecomment-2163997841
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was unable to build `hiawatha.override {enableTls = false;}` due to missing symbols, but that bitrot is also present on master, hence i could not test the if condition in the test.

LGTM
