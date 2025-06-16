From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: make meta.position overridable
Date: Mon, 16 Jun 2025 13:46:27 +0000
Message-ID: <359191.c2976731895@nixpkgs.nixlore.dev>
In-Reply-To: <359191@nixpkgs.nixlore.dev>
References: <359191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359191#issuecomment-2976731895
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't talking about overrides specifically, rather inheriting meta in general in package expressions. Due to the inherent breakage of `meta.position` it's a bad practice to inherit meta wholesale and should be corrected irrespective of this PR. Here's an example I fixed: https://github.com/NixOS/nixpkgs/pull/334036
