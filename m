From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Thu, 13 Jun 2024 14:17:02 +0000
Message-ID: <310617.c2165808196@nixpkgs.nixlore.dev>
In-Reply-To: <310617@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#issuecomment-2165808196
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also not sure that the right thing to do here is to separate the expressions for the v1 and version 2 attributes... If they are separate, they might eventually change through out time differently. If the current `common.nix` would have been very complicated, I'd agree it would be smarter to share a `common.nix` file, like what they do with the different Thunderbird variants, and the chromium and Firefox variants... This is such a simple and classic expression that it doesn't worth it IMO.
