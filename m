From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Tue, 28 Oct 2025 17:56:42 +0000
Message-ID: <422272.c3457780619@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3457780619
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `either moduleA moduleB`

This is unfortunately not a useful type.
Here's a doc update that explains it:
 - https://github.com/NixOS/nixpkgs/pull/456505

tl;dr it always picks `moduleA` and that's somewhat intentional.
