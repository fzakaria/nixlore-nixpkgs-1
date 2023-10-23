From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: use (lib.getBin pkgsBuildBuild.glibc) to generate locales
Date: Mon, 23 Oct 2023 22:39:28 +0000
Message-ID: <262881.c1776133397@nixpkgs.nixlore.dev>
In-Reply-To: <262881@nixpkgs.nixlore.dev>
References: <262881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262881#issuecomment-1776133397
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build pkgsMusl.pkgsCross.gnu64.hello

Should work now.
