From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Duplicate pinentryPackage in Plasma6 and XServer in f471be9 in `nixos-unstable-small`
Date: Mon, 18 Mar 2024 09:16:59 +0000
Message-ID: <296797.c2003286879@nixpkgs.nixlore.dev>
In-Reply-To: <296797@nixpkgs.nixlore.dev>
References: <296797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296797#issuecomment-2003286879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can probably work around by setting the pinentry for xserver with `mkOverride 1100`
