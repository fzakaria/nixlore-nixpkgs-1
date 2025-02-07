From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: init module
Date: Fri, 07 Feb 2025 13:24:10 +0000
Message-ID: <374070.c2642911806@nixpkgs.nixlore.dev>
In-Reply-To: <374070@nixpkgs.nixlore.dev>
References: <374070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374070#issuecomment-2642911806
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module contained `lib.mdDoc` which is deprecated. This caused a fail in the checks. As far as I could gather option descriptions are seen as markdown by default now (https://github.com/NixOS/nixpkgs/blob/a2a0316319cc0625ab75baba5084aacb272ba6d0/lib/options.nix#L407), so removing `lib.mdDoc` should not cause any issues in this case. While editing the code I also noticed some back ticks were missing in the description code block, added those as well :).

In short, my PR can be reviewed.
