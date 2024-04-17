From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove file-wide `with lib;` uses in nixos/modules/programs
Date: Wed, 17 Apr 2024 15:00:36 +0000
Message-ID: <304773.c2061474751@nixpkgs.nixlore.dev>
In-Reply-To: <304773@nixpkgs.nixlore.dev>
References: <304773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304773#issuecomment-2061474751
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm thinking about how I should organize this, cuz this commit still touches the `soundmodem` module, and I personally would like not to keep the breakage in.
