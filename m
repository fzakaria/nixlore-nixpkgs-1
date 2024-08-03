From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bumblebee-status
Date: Sat, 03 Aug 2024 14:55:24 +0000
Message-ID: <332005.c2266747952@nixpkgs.nixlore.dev>
In-Reply-To: <332005@nixpkgs.nixlore.dev>
References: <332005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332005#issuecomment-2266747952
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue with python 3.12:
https://github.com/tobi-wan-kenobi/bumblebee-status/issues/1018

Needs patch or version after this (there are no version tags with it atm):
https://github.com/tobi-wan-kenobi/bumblebee-status/pull/1019
https://github.com/tobi-wan-kenobi/bumblebee-status/commit/2fe8f1ff1444daf155b18318005f33a76a5d64b4
