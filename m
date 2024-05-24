From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] ibus-engines.mozc-ut: init at 2.30.5544.102
Date: Fri, 24 May 2024 10:58:02 +0000
Message-ID: <314248.rc1613290744@nixpkgs.nixlore.dev>
In-Reply-To: <314248.rc1613255818@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev> <314248.rc1613255818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248#discussion_r1613290744
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mozcdic-ut-alt-cannadic/package.nix b/pkgs/by-name/mo/mozcdic-ut-alt-cannadic/package.nix
> @@ -0,0 +1,38 @@
> +{ lib

Thanks for checking these out so quickly!
I think it is better to create a wrapper too, but It is very convenient having the auto-update script running. Is there a way to have the auto-update happen without creating multiple derivations?
