From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea does not include `git-upload-pack`
Date: Tue, 30 Jul 2024 12:42:53 +0000
Message-ID: <330885.c2258259856@nixpkgs.nixlore.dev>
In-Reply-To: <330885@nixpkgs.nixlore.dev>
References: <330885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330885#issuecomment-2258259856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already do that https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/gitea.nix#L528 so the issue is on your side.

> Add a user with ssh acces, create empty repo

You can't just add any user. The gitea user should be used which works on my end without extra configuration. You obviously also need to enable services.openssh
