From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Sun, 04 Feb 2024 22:40:12 +0000
Message-ID: <286172.c1925950736@nixpkgs.nixlore.dev>
In-Reply-To: <286172@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#issuecomment-1925950736
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Write a function that converts octal to decimal

This happened. The function name `toIntBase8` sounds weird, but it follows the naming in `lib`.
