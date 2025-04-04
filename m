From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: build in hydra
Date: Fri, 04 Apr 2025 13:29:34 +0000
Message-ID: <396026.c2778738941@nixpkgs.nixlore.dev>
In-Reply-To: <396026@nixpkgs.nixlore.dev>
References: <396026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396026#issuecomment-2778738941
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I guess, though I'm thinking of those who (like me) use `nixpkgs-review` to confirm no builds are broken - without this change, the tool avoids building the wrapped derivations, potentially leaving a testing gap.
