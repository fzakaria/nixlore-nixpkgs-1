From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `tmp.nix`: mount `/tmp` on a `tmpfs`
Date: Tue, 04 Nov 2025 00:10:04 +0000
Message-ID: <338181.c3483104223@nixpkgs.nixlore.dev>
In-Reply-To: <338181@nixpkgs.nixlore.dev>
References: <338181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338181#issuecomment-3483104223
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm going to convert this to a draft until it includes the necessary change to make nix-daemon use `/var/tmp` by default. 

Nix has changed its build dir to outside `/tmp` in commit [`88b7db1`](https://github.com/NixOS/nix/commit/88b7db1ba455926868dd61f5ea39e454e5fb0433). Can this PR be reviewed again?
