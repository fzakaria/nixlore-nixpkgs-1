From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] zoom-us: use `buildFHSEnv`, update, `xdg-desktop-portal`, minor improvements
Date: Sat, 03 May 2025 18:22:24 +0000
Message-ID: <397036.c2848746298@nixpkgs.nixlore.dev>
In-Reply-To: <397036@nixpkgs.nixlore.dev>
References: <397036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397036#issuecomment-2848746298
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I don't mean under a different name, rather as darwin.nix in this directory under a top-level if statement. What I mean by "separate package" is that the method of packaging that works on Linux — buildFHSEnv — likely isn't right for Darwin. It'll need some other way of packaging. Feel free to find that way out.
