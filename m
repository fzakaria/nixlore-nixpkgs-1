From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 KMail fails to find akonadi_control
Date: Sun, 17 Mar 2024 12:19:43 +0000
Message-ID: <292450.c2002437652@nixpkgs.nixlore.dev>
In-Reply-To: <292450@nixpkgs.nixlore.dev>
References: <292450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292450#issuecomment-2002437652
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried on another system with the plasma6 pr merged already into nixos-unstable, where akonadi still did work.
Then I then updated it to the current unstable and akonadi was broken.
To my perceptions, something got broken shortly after the intial plasma6 PR got merged into nixos-unstable.
