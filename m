From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Thu, 17 Jul 2025 19:53:47 +0000
Message-ID: <412029.c3085290991@nixpkgs.nixlore.dev>
In-Reply-To: <412029@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#issuecomment-3085290991
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from the nix perspective, that does look nicer.
i think what originally caused the approach i went with now tho was that kdl nodes may have a relevant order, which would go lost in nix attrsets. as such, i'd wonder if such an approach might not be best off as an opt-in thing rather than as the default.
