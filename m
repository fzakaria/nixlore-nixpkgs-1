From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: partially revert #181674
Date: Mon, 23 Oct 2023 20:52:27 +0000
Message-ID: <262135.c1776001687@nixpkgs.nixlore.dev>
In-Reply-To: <262135@nixpkgs.nixlore.dev>
References: <262135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262135#issuecomment-1776001687
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah okay, I am still using the stable release so that explains it. In any case, I can merge this if you are ready.

Honestly since the major is hardcoded the only way this could cause problems would be if it created a node where previously it wouldnt when `nvidia-frontend` is absent. But since the rules are bound to the nvidia kernel module I don't believe this is possible.
