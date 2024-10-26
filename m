From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: init module
Date: Sat, 26 Oct 2024 13:28:06 +0000
Message-ID: <348588.c2439584763@nixpkgs.nixlore.dev>
In-Reply-To: <348588@nixpkgs.nixlore.dev>
References: <348588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348588#issuecomment-2439584763
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That being said, I'm also not sure that we have the unit file in the right location in the derivation output. I thought they had to be in lib, I'm not sure if they are also picked up correctly from etc.

It is getting picked up, see https://github.com/NixOS/nixpkgs/pull/348588#discussion_r1807594877
