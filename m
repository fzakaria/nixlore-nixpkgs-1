From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add `mingw` support
Date: Wed, 13 Mar 2024 19:04:29 +0000
Message-ID: <295344.c1995419465@nixpkgs.nixlore.dev>
In-Reply-To: <295344@nixpkgs.nixlore.dev>
References: <295344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295344#issuecomment-1995419465
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And you're using Nix to build that?

I am using nix to build all the dependencies and create the .iss file. I need to manually run inno setup to do the final packaging. Working on seeing if I can add inno setup to nixpkgs
