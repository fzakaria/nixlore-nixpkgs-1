From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gollum: make preStart conditional
Date: Mon, 02 Mar 2026 16:43:34 +0000
Message-ID: <374981.r3877332386@nixpkgs.nixlore.dev>
In-Reply-To: <374981@nixpkgs.nixlore.dev>
References: <374981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374981#pullrequestreview-3877332386
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only now I actually understood why a user would want to have a bare repo in the first place.
Can't we check at runtime and only run `git init` if the repo isn't bare? For example by only running if `.git/` exists? Adding another config option that people have to be aware about just introduces another failure mode.
