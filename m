From: "alkasm" <alkasm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages: init nominal and dependencies
Date: Fri, 06 Jun 2025 19:42:29 +0000
Message-ID: <413747.rc2132817988@nixpkgs.nixlore.dev>
In-Reply-To: <413747.rc2132798623@nixpkgs.nixlore.dev>
References: <413747@nixpkgs.nixlore.dev> <413747.rc2132798623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413747#discussion_r2132817988
X-GitHub-Login: alkasm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nominal/default.nix b/pkgs/development/python-modules/nominal/default.nix

For `optional-dependencies`, I'm only going to include one of the optional groups (`protos`)--`nptdms` is not packaged in nixpkgs, and the other optional group is not used/needs to be removed upstream
