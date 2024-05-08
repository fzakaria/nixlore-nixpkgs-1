From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamtinkerlaunch: 12.12 -> 12.12-unstable-2024-05-03
Date: Wed, 08 May 2024 19:48:00 +0000
Message-ID: <305277.c2101311359@nixpkgs.nixlore.dev>
In-Reply-To: <305277@nixpkgs.nixlore.dev>
References: <305277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305277#issuecomment-2101311359
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you check if it fixes #309510?

@Aleksanaa it doesn't. steamtinkerlaunch requires FHS environment to function properly so eg. in Steam.
