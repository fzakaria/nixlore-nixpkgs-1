From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] auditwheel: move to python3Packages, 5.1.2 -> 5.4.0
Date: Fri, 01 Dec 2023 00:04:55 +0000
Message-ID: <271225.c1834961655@nixpkgs.nixlore.dev>
In-Reply-To: <271225@nixpkgs.nixlore.dev>
References: <271225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271225#issuecomment-1834961655
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The auditwheel change is required to fix `python310.pkgs.playwright`. But the whole reason I wanted to fix playwright was to fix jupyterhub.
