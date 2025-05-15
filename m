From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kitty
Date: Thu, 15 May 2025 13:00:10 +0000
Message-ID: <353489.c2883731061@nixpkgs.nixlore.dev>
In-Reply-To: <353489@nixpkgs.nixlore.dev>
References: <353489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353489#issuecomment-2883731061
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed with various fixes, most recently in Kitty v0.42.0 (https://github.com/kovidgoyal/kitty/commit/5c0b7297feb9dfec6f3db900bdabc2828f9bcaf9), confirmed Kitty builds on latest nixos-unstable on aarch64-darwin with sandbox=true.
