From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bundlewrap: 4.22.0 -> 4.23.1
Date: Mon, 23 Jun 2025 05:08:44 +0000
Message-ID: <419159.r2948676596@nixpkgs.nixlore.dev>
In-Reply-To: <419159@nixpkgs.nixlore.dev>
References: <419159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419159#pullrequestreview-2948676596
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`meta.changelog` missing
Also, this shouldn't be in `python3Packages` since, afaict, it doesn't provide a public Python API.
