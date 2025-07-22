From: "ShooTeX" <ShooTeX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acl: unavailable for arm64-apple-darwin, breaking darwin-system build
Date: Tue, 22 Jul 2025 17:38:23 +0000
Message-ID: <425180.c3104034185@nixpkgs.nixlore.dev>
In-Reply-To: <425180@nixpkgs.nixlore.dev>
References: <425180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425180#issuecomment-3104034185
X-GitHub-Login: ShooTeX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to be related to this?

https://github.com/NixOS/nixpkgs/pull/418144

edit: okay, took me way too long to figure this out but this has nothing to do with acl itself it was xcp that was broken
