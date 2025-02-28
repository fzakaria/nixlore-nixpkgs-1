From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ghostty: init
Date: Fri, 28 Feb 2025 18:59:16 +0000
Message-ID: <383728.c2691347746@nixpkgs.nixlore.dev>
In-Reply-To: <383728@nixpkgs.nixlore.dev>
References: <383728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383728#issuecomment-2691347746
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this the same as the home manager module it directly configures it through the https://nix-community.github.io/home-manager/options.xhtml#opt-programs.ghostty.settings but globally on all users?

Also jcollie mentioned this in the previous pr:
https://github.com/NixOS/nixpkgs/pull/383645#issuecomment-2671950857
