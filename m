From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.requests: 2.31.0 -> 2.32.2
Date: Wed, 22 May 2024 08:42:36 +0000
Message-ID: <313599.c2124209321@nixpkgs.nixlore.dev>
In-Reply-To: <313599@nixpkgs.nixlore.dev>
References: <313599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313599#issuecomment-2124209321
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads up on this one, it might break some of the packages depending on it ([notably `docker-py`](https://github.com/docker/docker-py/issues/3256)): https://github.com/psf/requests/issues/6707
