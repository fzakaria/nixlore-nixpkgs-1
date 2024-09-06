From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spaces in path crash nix
Date: Fri, 06 Sep 2024 23:35:42 +0000
Message-ID: <340356.c2336414488@nixpkgs.nixlore.dev>
In-Reply-To: <340356@nixpkgs.nixlore.dev>
References: <340356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340356#issuecomment-2336414488
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an issue in nixpkgs, not devenv itself. Paths are not correctly escaped in bash scripts and compiler flags. There are several issues there covering this topic.
