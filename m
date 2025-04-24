From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools: passthru postExtract option to wrapType2
Date: Thu, 24 Apr 2025 11:55:47 +0000
Message-ID: <399356.c2827352817@nixpkgs.nixlore.dev>
In-Reply-To: <399356@nixpkgs.nixlore.dev>
References: <399356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399356#issuecomment-2827352817
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zh4ngx why is putting the `postExtract` in the extract not a option for you?

I think the change to extractType2 is not necessary.

I've created https://github.com/NixOS/nixpkgs/pull/401415 that solves this like other packages for example 
https://github.com/NixOS/nixpkgs/blob/94bf536ca041f278581f1f35244c94ceb56add71/pkgs/by-name/je/jetbrains-toolbox/package.nix#L44
