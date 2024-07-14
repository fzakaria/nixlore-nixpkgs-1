From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud{28,29}Packages: update; revamp generation script
Date: Sun, 14 Jul 2024 07:19:01 +0000
Message-ID: <326947.c2227223330@nixpkgs.nixlore.dev>
In-Reply-To: <326947@nixpkgs.nixlore.dev>
References: <326947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326947#issuecomment-2227223330
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this makes more sense since it doesn't require any non-core packages, and guarantees compatibility by using nix as the hasher. To me this made more sense than rewriting the fetcher, and I think rewriting the fetcher would be more trouble than it would be worth here, as you'd need to unpack it anyways. Leaving it as fetchzip means you don't have to handle that manually.
