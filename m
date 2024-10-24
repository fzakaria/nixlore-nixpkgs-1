From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: more Bazel versions
Date: Thu, 24 Oct 2024 03:52:12 +0000
Message-ID: <339241.c2434195016@nixpkgs.nixlore.dev>
In-Reply-To: <339241@nixpkgs.nixlore.dev>
References: <339241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339241#issuecomment-2434195016
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you trying to build Skia as a nix package or just building it / contributing to it while using NixOS as your OS? If you're trying to build it as a nix package it would also be ok to patch it to build with whatever version of bazel we have in the tree / you're using in your derivation.
