From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kando: 1.7.0 -> 1.8.0
Date: Wed, 02 Apr 2025 12:57:25 +0000
Message-ID: <395458.c2772483531@nixpkgs.nixlore.dev>
In-Reply-To: <395458@nixpkgs.nixlore.dev>
References: <395458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395458#issuecomment-2772483531
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof, sorry for breaking this. I'm wondering if we shouldn't disable configurePhase in npmDeps, instead of this workaround ...
