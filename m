From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: drop useWizard
Date: Wed, 04 Jun 2025 16:05:36 +0000
Message-ID: <413325.c2940595349@nixpkgs.nixlore.dev>
In-Reply-To: <413325@nixpkgs.nixlore.dev>
References: <413325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413325#issuecomment-2940595349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found one usage of this on grep.app and that confirms my suspicion that the feature is broke since at least 2 years https://github.com/niki-on-github/nixos-k3s/blob/c778f9d9d2d7bd6cc2bbd70154a26043d91476e0/systems/x86_64-linux/supermicro-k3s/default.nix#L200
