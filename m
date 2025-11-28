From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Include Haskell packages documentation only if documentation.doc.enable is set
Date: Fri, 28 Nov 2025 14:10:37 +0000
Message-ID: <316768.c3589483791@nixpkgs.nixlore.dev>
In-Reply-To: <316768@nixpkgs.nixlore.dev>
References: <316768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316768#issuecomment-3589483791
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have `doc.enable = false;`? Cuz for me (i wanted to install Cachix to systemPackages) it _did_ prevent docs installation (1.5 GB!).

Your ticket seems similar to what I wanted to report, but that single thing (about doc.enable) is what seemingly different
