From: "ilikefrogs101" <ilikefrogs101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Fri, 29 Mar 2024 00:25:01 +0000
Message-ID: <285941.c2026368854@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2026368854
X-GitHub-Login: ilikefrogs101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I also would like to try it out. If you found out how to get it, would love to know.

if you download the files you can add this into your config

let
  godot4-mono = pkgs.callPackage /path/to/godot4-mono/default.nix {};
in 

then it can go in your environment.systemPackages like normal
(You will have to compile it yourself tho, cannot fetch from the cache)
