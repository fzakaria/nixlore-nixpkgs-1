From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-{rebuild; install}: rework logic; use `system.nix`
Date: Sun, 21 Sep 2025 17:34:42 +0000
Message-ID: <389487.c3316142354@nixpkgs.nixlore.dev>
In-Reply-To: <389487@nixpkgs.nixlore.dev>
References: <389487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389487#issuecomment-3316142354
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder how to deal with nixos-rebuild-ng: should this PR implement the feature in both tools or only target nixos-rebuild and let someone else implement it?
> 
> pinging @thiagokokada for his opinion.

`nixos-rebuild` is in freeze mode and shouldn't be receiving new features. So unless those changes are something that is going to break activation to old version, I would strong recommend this PR being dropped and reworked in `nixos-rebuild-ng` where all new features should go.
