From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stripzip-rs: init at 0.0.2, canonicalize-jars-hook: use stripzip-rs, canonicalize-jar: remove
Date: Mon, 11 Mar 2024 18:10:47 +0000
Message-ID: <286805.c1989123079@nixpkgs.nixlore.dev>
In-Reply-To: <286805@nixpkgs.nixlore.dev>
References: <286805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286805#issuecomment-1989123079
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah adding to `mkDerivation` is probably overkill and would require a lot of approvals, but the circular dependency can easily be resolved. Mass rebuilds are common but you need to PR them against `staging`.
