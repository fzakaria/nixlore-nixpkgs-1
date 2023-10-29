From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: 0.11.1 -> 0.11.3
Date: Sun, 29 Oct 2023 13:54:09 +0000
Message-ID: <264160.c1784120396@nixpkgs.nixlore.dev>
In-Reply-To: <264160@nixpkgs.nixlore.dev>
References: <264160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264160#issuecomment-1784120396
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the PR!
in general, I think it's better to have the version pinned, as every upgrade will be intentional and won't burden the general version upgrade.
everytime a general upgrade is made, it takes time to make sure everything builds with the new version. All in all, a definite version is more work for the current maintainer but less work for others.
