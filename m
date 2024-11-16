From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage: refactor to support finalAttrs pattern
Date: Sat, 16 Nov 2024 18:50:57 +0000
Message-ID: <354999.c2480735071@nixpkgs.nixlore.dev>
In-Reply-To: <354999@nixpkgs.nixlore.dev>
References: <354999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354999#issuecomment-2480735071
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reverse order would be better for me better: the support finalAttrs pattern was just 2 lines of change after having done the refactoring for overridability.

Ah. I wonder if it would be better to split the override fix commit into a seperate PR. finalAttrs pattern with 0 rebuilds can target master while the overridability commit can't. Guess that won't be happening.
