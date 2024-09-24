From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: add devshell
Date: Tue, 24 Sep 2024 05:05:36 +0000
Message-ID: <344127.c2370174747@nixpkgs.nixlore.dev>
In-Reply-To: <344127@nixpkgs.nixlore.dev>
References: <344127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344127#issuecomment-2370174747
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-vet is wrong here:

 - pkgs/by-name/sw/switch-to-configuration-ng: File shell.nix at line 2 contains the path expression "../../../.." which may point outside the directory of that package.

This is not true.
