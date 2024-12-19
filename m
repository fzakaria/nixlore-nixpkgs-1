From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvs-studio: 7.33.85330.89 -> 7.34.87460.207
Date: Thu, 19 Dec 2024 18:38:34 +0000
Message-ID: <366385.c2555528426@nixpkgs.nixlore.dev>
In-Reply-To: <366385@nixpkgs.nixlore.dev>
References: <366385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366385#issuecomment-2555528426
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It happened to work for Linux, but this version doesn't exist for Darwin at the moment. Furthermore, 

1) The derivation has an old date for the archive capture
2) It seems like someone (presumably a human) actually made a capture beforehand

Hence, https://github.com/NixOS/nixpkgs/pull/366610.
