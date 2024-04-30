From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pygame: unbreak
Date: Tue, 30 Apr 2024 12:54:20 +0000
Message-ID: <304471.c2085252439@nixpkgs.nixlore.dev>
In-Reply-To: <304471@nixpkgs.nixlore.dev>
References: <304471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304471#issuecomment-2085252439
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the breakages strike me as random

@ofborg build python312Packages.pygame python311Packages.pygame python312Packages.pygame.passthru python311Packages.pygame.passthru
