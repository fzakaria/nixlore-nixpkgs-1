From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lyra-cursors: init at 0-unstable-2021-12-04
Date: Wed, 20 Nov 2024 17:58:41 +0000
Message-ID: <308515.r2449343452@nixpkgs.nixlore.dev>
In-Reply-To: <308515@nixpkgs.nixlore.dev>
References: <308515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308515#pullrequestreview-2449343452
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good; sorry this took a while! I’ve confirmed the build on Darwin. Do you want this backporting to 24.11?

Edit: Ah, you need to run the formatter though :) And while you’re at it, we prefer to avoid `with lib;` these days.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
