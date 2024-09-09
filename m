From: "burke" <burke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_bundlerEnv:_can=E2=80=99t_use_more_than_one_gem_from_the_sa?= =?utf-8?q?me_Git_repo?=
Date: Mon, 09 Sep 2024 17:57:00 +0000
Message-ID: <339783.c2338737285@nixpkgs.nixlore.dev>
In-Reply-To: <339783@nixpkgs.nixlore.dev>
References: <339783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339783#issuecomment-2338737285
X-GitHub-Login: burke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember struggling with this and ripping apart a bunch of code to try to make this not redundantly clone the same repo... if I ended up coming to a solution there, it was not clean.

IMO the nix/ruby stuff all pretty much needs a rewrite.
