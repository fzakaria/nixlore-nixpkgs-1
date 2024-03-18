From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nethack 3.6.7
Date: Mon, 18 Mar 2024 14:15:57 +0000
Message-ID: <294751.c2004039613@nixpkgs.nixlore.dev>
In-Reply-To: <294751@nixpkgs.nixlore.dev>
References: <294751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294751#issuecomment-2004039613
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in https://github.com/NetHack/NetHack/commit/1a0ee44760c4353128da223a83319cc0bcb97047. The Nethack build system is undergoing a pretty significant refactor so patching 3.6.7 is nontrivial, but this is an easy fix once 3.7 arrives.
