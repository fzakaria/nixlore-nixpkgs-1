From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dokuwiki: Don't force http with Caddy
Date: Sun, 05 Jan 2025 18:05:52 +0000
Message-ID: <327743.c2571706709@nixpkgs.nixlore.dev>
In-Reply-To: <327743@nixpkgs.nixlore.dev>
References: <327743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327743#issuecomment-2571706709
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow NixOS tests with Caddy fail on master, also `nixosTests.dokuwiki`. 

Here's my fix https://github.com/NixOS/nixpkgs/pull/371205

Probably we'll have to do this for Dokuwiki module too?
