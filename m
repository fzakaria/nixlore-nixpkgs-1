From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dokuwiki: Don't force http with Caddy
Date: Fri, 06 Sep 2024 08:51:15 +0000
Message-ID: <327743.c2333565422@nixpkgs.nixlore.dev>
In-Reply-To: <327743@nixpkgs.nixlore.dev>
References: <327743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327743#issuecomment-2333565422
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this really makes sense to me. would it be possible to somehow deprecate the old behaviour and add a warning while upgrading? so that we won't break the behaviour with the next release and add a deprecation warning
