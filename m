From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `haskellPackages.haskelldb`
Date: Mon, 30 Sep 2024 08:08:24 +0000
Message-ID: <328731.c2382401683@nixpkgs.nixlore.dev>
In-Reply-To: <328731@nixpkgs.nixlore.dev>
References: <328731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328731#issuecomment-2382401683
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure how to fix it

The first step is to try to build it and see if you can determine why it is marked broken.  The output you've pasted explains how to do this (with `NIXPKGS_ALLOW_BROKEN`).
