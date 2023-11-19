From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] changelog-d: init / `justStaticExecutables`
Date: Sun, 19 Nov 2023 15:50:16 +0000
Message-ID: <268487.r1738645970@nixpkgs.nixlore.dev>
In-Reply-To: <268487@nixpkgs.nixlore.dev>
References: <268487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268487#pullrequestreview-1738645970
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Technically this is a minor breaking change, since e.g. `haskellPackages.changelog-d.tests` doesn't exist anymore. Same for `updateScript` and the `-git-` version suffix.

This is fairly internal however, so I guess it might be fine.

Otherwise this looks good!

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
