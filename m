From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/users: `initialPassword` and `password` behave the same
Date: Thu, 19 Jun 2025 10:41:59 +0000
Message-ID: <417727.c2987612337@nixpkgs.nixlore.dev>
In-Reply-To: <417727@nixpkgs.nixlore.dev>
References: <417727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417727#issuecomment-2987612337
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Color me surprised, while the documentation mentions that they are pretty much equivalent they do have one minor difference: preference in mutable mode...

see here: https://github.com/NixOS/nixpkgs/blob/fe51d34885f7b5e3e7b59572796e1bcb427eccb1/nixos/modules/config/users-groups.nix
