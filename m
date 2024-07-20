From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.objexplore: refactor & adopt as co-maintainer
Date: Sat, 20 Jul 2024 20:00:19 +0000
Message-ID: <328700.c2241279155@nixpkgs.nixlore.dev>
In-Reply-To: <328700@nixpkgs.nixlore.dev>
References: <328700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328700#issuecomment-2241279155
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason i went for `substituteInPlace` was to preserve the lower bound, but i think this is less prone to error
