From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsign: init at 7.2
Date: Thu, 04 Sep 2025 13:55:02 +0000
Message-ID: <424990.c3253853600@nixpkgs.nixlore.dev>
In-Reply-To: <424990@nixpkgs.nixlore.dev>
References: <424990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424990#issuecomment-3253853600
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're commit message is wrong btw :p should be init at 7.2

Also if the package doesn't need variable expansion at runtime then ``makeBinaryWrapper`` is preferred over ``makeWrapper``.
Please also remove ``meta with lib`` usage.
