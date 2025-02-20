From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ghostty: init
Date: Thu, 20 Feb 2025 19:13:40 +0000
Message-ID: <383728.c2672441218@nixpkgs.nixlore.dev>
In-Reply-To: <383728@nixpkgs.nixlore.dev>
References: <383728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383728#issuecomment-2672441218
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is IMHO not an acceptable way to configure Ghostty just because it limits itself to a single CLI flag. The correct solution is to wait for https://github.com/ghostty-org/ghostty/pull/4845 (or a similar PR) that adds support for a global configuration file. Until that lands, people can add hacks like this to their personal configuration.
