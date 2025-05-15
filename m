From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty: version 0.39.1 fails to build on aarch64-darwin (Darwin with Home-Manager)
Date: Thu, 15 May 2025 13:00:20 +0000
Message-ID: <388020.c2883731526@nixpkgs.nixlore.dev>
In-Reply-To: <388020@nixpkgs.nixlore.dev>
References: <388020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388020#issuecomment-2883731526
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed in Kitty v0.42.0 (https://github.com/kovidgoyal/kitty/commit/5c0b7297feb9dfec6f3db900bdabc2828f9bcaf9), confirmed Kitty builds on latest nixos-unstable on aarch64-darwin with sandbox=true.
