From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amarok: 2.9.71 -> 3.0.0
Date: Mon, 20 May 2024 19:25:23 +0000
Message-ID: <312550.c2121062936@nixpkgs.nixlore.dev>
In-Reply-To: <312550@nixpkgs.nixlore.dev>
References: <312550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312550#issuecomment-2121062936
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems something broke :D

True that! No idea why, but `wrapQtAppsHook` got involved even if it wasn't needed before.
