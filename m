From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-retry: init at 1.7.0
Date: Wed, 09 Apr 2025 07:59:13 +0000
Message-ID: <397198.c2788700299@nixpkgs.nixlore.dev>
In-Reply-To: <397198@nixpkgs.nixlore.dev>
References: <397198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397198#issuecomment-2788700299
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test suite did hang for me previously, which is why I added this extra dependency in the first place.
Unfortunately it is rather difficult to find the hanging test ...

I think I only tried python3Packages.debugpy, which is 3.12. Running for other versions now.
