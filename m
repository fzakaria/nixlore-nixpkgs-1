From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: put tests into passthru
Date: Fri, 29 Dec 2023 17:28:56 +0000
Message-ID: <277579.c1872234480@nixpkgs.nixlore.dev>
In-Reply-To: <277579@nixpkgs.nixlore.dev>
References: <277579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277579#issuecomment-1872234480
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think Hydra automatically builds `passthrough.tests` so it will not build the tests as part of building `openssh`.
