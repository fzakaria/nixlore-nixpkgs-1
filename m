From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modifypatch: init
Date: Sun, 15 Sep 2024 10:58:54 +0000
Message-ID: <340845.rc1760021291@nixpkgs.nixlore.dev>
In-Reply-To: <340845.rc1751156472@nixpkgs.nixlore.dev>
References: <340845@nixpkgs.nixlore.dev> <340845.rc1751156472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340845#discussion_r1760021291
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modifypatchscript/package.nix b/pkgs/by-name/mo/modifypatchscript/package.nix

>I think that's a good idea, but it's a much more invasive change than this.

Is there any reason why you’d like to avoid larger changes? I like that this PR does not cause any rebuilds, but I’m not a fan of returning scripts as strings in Nix as such APIs don’t compose well.
