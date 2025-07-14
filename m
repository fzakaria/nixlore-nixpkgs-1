From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/windowManager.*: remove with lib, add package option
Date: Mon, 14 Jul 2025 18:53:20 +0000
Message-ID: <406398.c3070624601@nixpkgs.nixlore.dev>
In-Reply-To: <406398@nixpkgs.nixlore.dev>
References: <406398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406398#issuecomment-3070624601
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favour of `.package` options, because in changing them you only change one instance of the package, while with overlays the package's revdeps are getting recalculated as well
