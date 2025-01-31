From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] rustPlatform.fetchCargoTarball: deprecate
Date: Fri, 31 Jan 2025 15:57:43 +0000
Message-ID: <378288.c2627682224@nixpkgs.nixlore.dev>
In-Reply-To: <378288@nixpkgs.nixlore.dev>
References: <378288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378288#issuecomment-2627682224
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil do you know why eval is not failing here?  I know of at least one attribute, ja2-stracciatella, that produces a warning with this change on current staging-next, but CI is nevertheless happy.  OfBorg used to fail if any packages produced an evaluation warning I think.  (ja2-stracciatella will no longer be an example of a warning next time master is merged into staging-next btw.)
