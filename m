From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-lasuite: init at 0.0.9
Date: Fri, 16 May 2025 14:14:56 +0000
Message-ID: <401770.c2886848029@nixpkgs.nixlore.dev>
In-Reply-To: <401770@nixpkgs.nixlore.dev>
References: <401770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401770#issuecomment-2886848029
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately that change will take a few more months to land. The ecosystem just isn't in ready.

If this package requires django>=5, then we can set it `meta.broken = lib.versionOlder django.version "5"`.
