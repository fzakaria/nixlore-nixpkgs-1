From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules.nixosTest.setPackage: init
Date: Tue, 01 Jul 2025 11:07:53 +0000
Message-ID: <299542.c3023448622@nixpkgs.nixlore.dev>
In-Reply-To: <299542@nixpkgs.nixlore.dev>
References: <299542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299542#issuecomment-3023448622
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't claim to understand the details and implications of this, but I think one important property for nixpkgs-review is to be able to build the same `nixosTests.<...>` attributes on all 4 systems the same way. Otherwise, that part would become annoying, quickly. Also `<pkg>.passthru.tests` should work the same for all 4.
