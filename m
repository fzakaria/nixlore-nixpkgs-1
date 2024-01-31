From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: 16.0.6 -> 17.0.6 on Linux
Date: Wed, 31 Jan 2024 18:36:23 +0000
Message-ID: <285333.c1919706785@nixpkgs.nixlore.dev>
In-Reply-To: <285333@nixpkgs.nixlore.dev>
References: <285333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285333#issuecomment-1919706785
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat would a Hydra jobset for this make sense?  I don't expect there to be many regressions, but probably it's still not worth putting this straight into a staging cycle without having been fully tested first?
