From: "jvmncs" <jvmncs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] amp-cli: rewrite using writeShellApplication
Date: Fri, 04 Jul 2025 14:09:24 +0000
Message-ID: <422339.c3036420046@nixpkgs.nixlore.dev>
In-Reply-To: <422339@nixpkgs.nixlore.dev>
References: <422339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422339#issuecomment-3036420046
X-GitHub-Login: jvmncs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this can be split into two packages? A slower cadence, buildNpmPackage-based package, along with an amp-bin that moves faster? There's some precedent for this elsewhere in nixpkgs (although those are usually versioned explicitly, so not sure it's exactly the same).
