From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] zoom-us: use `buildFHSEnv`, update, `xdg-desktop-portal`, minor improvements
Date: Tue, 08 Apr 2025 17:16:27 +0000
Message-ID: <397036.c2787146582@nixpkgs.nixlore.dev>
In-Reply-To: <397036@nixpkgs.nixlore.dev>
References: <397036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397036#issuecomment-2787146582
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should drop Darwin support, since the Zoom package for macOS is so much more reliable and I know of no Darwin users. Having this package be more tightly focused on our NixOS usecase, I think, is a really good idea.

@Yarny0, would I prefer that I pushed commits into this PR if I make edits, or open a PR against your nixpkgs?
