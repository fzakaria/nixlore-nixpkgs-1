From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: add overridden versions of ollama to `all-packages.nix`
Date: Thu, 13 Jun 2024 08:30:55 +0000
Message-ID: <319205.c2164991538@nixpkgs.nixlore.dev>
In-Reply-To: <319205@nixpkgs.nixlore.dev>
References: <319205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319205#issuecomment-2164991538
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this PR also introduced `ollama.tests` eval failure on `linux`. Attempting to fix those as https://github.com/NixOS/nixpkgs/pull/319518
