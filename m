From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-23.11] bear: fix
Date: Tue, 27 Feb 2024 17:44:02 +0000
Message-ID: <291814.c1967281928@nixpkgs.nixlore.dev>
In-Reply-To: <291814@nixpkgs.nixlore.dev>
References: <291814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291814#issuecomment-1967281928
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

appears to fail on ofborg on Darwin due to some -X compiler flag getting included twice(?)
