From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules.nixosTest.setPackage: init
Date: Mon, 07 Jul 2025 19:11:20 +0000
Message-ID: <299542.c3046260018@nixpkgs.nixlore.dev>
In-Reply-To: <299542@nixpkgs.nixlore.dev>
References: <299542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299542#issuecomment-3046260018
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say it's not really an alternative, both are orthogonal. I think we'd want both:
- the ability to use `(pkg.override*).tests` to work on linux and `pkg.tests.nixos` to not be available on darwin (this PR) *and*
- the ability to run `(pkg.override*).tests` for a linux package from a darwin host (#423276)
