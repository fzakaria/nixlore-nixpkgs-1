From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krew: add missing runtime dependency git
Date: Wed, 05 Jun 2024 20:22:34 +0000
Message-ID: <317499.c2150901443@nixpkgs.nixlore.dev>
In-Reply-To: <317499@nixpkgs.nixlore.dev>
References: <317499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317499#issuecomment-2150901443
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it would make sense to use gitMinimal for this, in case people want to use it in a ci container?
