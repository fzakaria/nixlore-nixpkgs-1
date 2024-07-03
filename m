From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nodePackages.uglify-js: repackage with buildNpmPackage"
Date: Wed, 03 Jul 2024 19:24:19 +0000
Message-ID: <324378.c2207030997@nixpkgs.nixlore.dev>
In-Reply-To: <324378@nixpkgs.nixlore.dev>
References: <324378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324378#issuecomment-2207030997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all: How did ofborg not catch this? Second: a fix is here #324399

edit: I think I know why: we don't recurse nodePackages...
