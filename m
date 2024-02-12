From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.celery: disable failing test
Date: Mon, 12 Feb 2024 22:31:26 +0000
Message-ID: <285554.c1939718638@nixpkgs.nixlore.dev>
In-Reply-To: <285554@nixpkgs.nixlore.dev>
References: <285554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285554#issuecomment-1939718638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On high cores I am still running into this. Seems like hydra can build it with less cores but since I have some overlays which bust the cache I run into this.
