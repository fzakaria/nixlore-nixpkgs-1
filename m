From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.70.0 -> 1.72.0
Date: Tue, 20 Aug 2024 16:56:34 +0000
Message-ID: <335973.c2299323949@nixpkgs.nixlore.dev>
In-Reply-To: <335973@nixpkgs.nixlore.dev>
References: <335973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335973#issuecomment-2299323949
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this have included a breaking changes notice in the release notes? Per the release notes on the website, 1.72.0 no longer supports MacOS 10.15, which I believe is still supported by Nix since we have SDK 10.12 packaged. If that's incorrect and we only support, say, 11+, I haven't found that documented anywhere, and that probably should be documented, or documented in a more accessible place if it is already(maybe on the MacOS installation page of nixos.org?)
