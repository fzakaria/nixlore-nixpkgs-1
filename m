From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: style guide for use of `with`
Date: Thu, 18 Apr 2024 15:23:46 +0000
Message-ID: <292468.c2064219041@nixpkgs.nixlore.dev>
In-Reply-To: <292468@nixpkgs.nixlore.dev>
References: <292468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2064219041
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> guess it's time to discourage `with lib` in meta.

I'm still on the fence with the removal of `with lib` in meta. In the example which was given, couldn't you have `version'` and `lib.version` to explicitly state which ones? Or you could use `let..in` and `inherit (lib) ...`? Imo, the removal of `with lib;` in meta and leaving everything to have the "long form" of pulling data does not look as clean as the `with lib;` way.
