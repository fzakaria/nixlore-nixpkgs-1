From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL2_image: 2.6.3 -> 2.8.2
Date: Thu, 14 Dec 2023 13:53:45 +0000
Message-ID: <274185.c1855894887@nixpkgs.nixlore.dev>
In-Reply-To: <274185@nixpkgs.nixlore.dev>
References: <274185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274185#issuecomment-1855894887
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check failures come from here: https://github.com/hedgewars/hw/blob/master/hedgewars/uTextures.pas#L235

Worth checking if `SDL2_image` changes stopped advertising alpha channel for some `.png` files.
