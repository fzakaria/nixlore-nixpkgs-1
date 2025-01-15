From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use the API tarball endpoint for `private`
Date: Wed, 15 Jan 2025 10:10:43 +0000
Message-ID: <321484.c2592215960@nixpkgs.nixlore.dev>
In-Reply-To: <321484@nixpkgs.nixlore.dev>
References: <321484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321484#issuecomment-2592215960
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Missing enhancement: most? github enterprise instances have SAML/OIDC protection and redirects in front of the instance. So fetchurl will never reach the download and will get redirected to the login page.
> 
> Would it be a good enhancement to call the tarball API without "private" being set and a different flag instead? "private" requires special ENV to get set and i would love to see support for nix.conf netrc-file or access-tokens which may get used

I think that's a separate enhancement, so warrants its own issue and/or PR rather than trying to roll it into this PR.
