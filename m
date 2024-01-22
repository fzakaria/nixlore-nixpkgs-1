From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] man-pages: 5.13 -> 6.05.01; install in parallel
Date: Mon, 22 Jan 2024 12:15:33 +0000
Message-ID: <280608.c1903882649@nixpkgs.nixlore.dev>
In-Reply-To: <280608@nixpkgs.nixlore.dev>
References: <280608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280608#issuecomment-1903882649
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small correction: buildPhase doesn't run `make build`, it runs `make`.
