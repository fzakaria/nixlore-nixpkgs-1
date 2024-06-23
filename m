From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Feature Request] tmux: Add ability to add own configureFlags
Date: Sun, 23 Jun 2024 23:35:33 +0000
Message-ID: <268472.c2185360224@nixpkgs.nixlore.dev>
In-Reply-To: <268472@nixpkgs.nixlore.dev>
References: <268472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268472#issuecomment-2185360224
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO we can close this since tmux can be overridden as @7c6f434c described via an overlay and the main reason for the override, sixel support, is now enabled.
