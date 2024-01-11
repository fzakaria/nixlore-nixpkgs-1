From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: fix build when doCheck = false
Date: Thu, 11 Jan 2024 06:58:11 +0000
Message-ID: <275867.c1886412355@nixpkgs.nixlore.dev>
In-Reply-To: <275867@nixpkgs.nixlore.dev>
References: <275867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275867#issuecomment-1886412355
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, this should work but I am still not sure why we would want this.

Disabling tests is outside of regular use case IMO, and if a person is already overriding `doCheck`, they can just as well pass the appropriate flags, so I do not see the point of increasing the complexity of the expression.

Sorry, I should have been clearer about considering this something that should be done by the consumer.
