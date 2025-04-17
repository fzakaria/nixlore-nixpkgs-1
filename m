From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: add rsync to wrapper
Date: Thu, 17 Apr 2025 07:42:42 +0000
Message-ID: <399084.c2812070795@nixpkgs.nixlore.dev>
In-Reply-To: <399084@nixpkgs.nixlore.dev>
References: <399084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399084#issuecomment-2812070795
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say this is just a "best effort solution" as we find missing deps. The case for rsync is that it is included in `environment.defaultPackages`. I have that option empty, while the original package author probably had it at default, such that they had rsync installed.

I guess it could be possible to also add some basic tests to the Nix package, but I'd say that's outside the scope of this PR.
