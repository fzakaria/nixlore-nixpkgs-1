From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsign: init at 7.2
Date: Fri, 05 Sep 2025 01:12:20 +0000
Message-ID: <424990.c3256699034@nixpkgs.nixlore.dev>
In-Reply-To: <424990@nixpkgs.nixlore.dev>
References: <424990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424990#issuecomment-3256699034
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You're commit message is wrong btw :p should be init at 7.2

ahh thanks

> Also if the package doesn't need variable expansion at runtime then makeBinaryWrapper is preferred over makeWrapper.
Please also remove meta with lib usage.

It doesn't, thanks, updated

> The Darwin platforms should be marked broken (with meta.broken = stdenv.hostPlatform.isDarwin;) for now and probably be fixed later.

Added
