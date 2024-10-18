From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotosocial: 0.16.0 -> 0.17.0
Date: Fri, 18 Oct 2024 09:38:22 +0000
Message-ID: <348762.c2421980804@nixpkgs.nixlore.dev>
In-Reply-To: <348762@nixpkgs.nixlore.dev>
References: <348762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348762#issuecomment-2421980804
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO, we should actually try to match upstream's toolchain version, otherwise we end up introducing bugs, as seen in the original issue.

It doesn't look like we do that nixpkgs-wide, so I'm not sure what to do in this case. cc @zowoq as someone who's worked on the Go infrastructure a lot.
