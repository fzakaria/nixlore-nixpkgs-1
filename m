From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik,authentik-outposts.ldap: 2024.2.2 -> 2024.6.0
Date: Tue, 09 Jul 2024 18:12:32 +0000
Message-ID: <313989.r2167043646@nixpkgs.nixlore.dev>
In-Reply-To: <313989@nixpkgs.nixlore.dev>
References: <313989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313989#pullrequestreview-2167043646
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Everything build. Not really easy to test given we do not have a module to do the setup but at least all binaries start.

Result of `nixpkgs-review pr 313989` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- authentik
- authentik-outposts.ldap
- authentik-outposts.radius

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
