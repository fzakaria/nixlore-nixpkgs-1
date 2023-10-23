From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tandoor-recipes: Simplify test setup
Date: Mon, 23 Oct 2023 08:31:18 +0000
Message-ID: <262864.c1774685939@nixpkgs.nixlore.dev>
In-Reply-To: <262864@nixpkgs.nixlore.dev>
References: <262864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262864#issuecomment-1774685939
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using Postgres in the test is to have a showcase of how to setup the module with that DB as a backend: this is the recommended setup by upstream and what should be tested as it is what is most likely to be used when setting up the service.
