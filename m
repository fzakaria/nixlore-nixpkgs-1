From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Wed, 06 Aug 2025 07:43:47 +0000
Message-ID: <383165.c3157832605@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#issuecomment-3157832605
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option for better long-term solution would be to just get rid of `pkgsStatic` as a separate package set, see my proposal in https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-3157823474.

But again, this is not a short term fix for a concrete regression that we currently have.
