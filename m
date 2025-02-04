From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.tailwindcss: drop and replace with alias to pkgs.tailwindcss
Date: Tue, 04 Feb 2025 22:48:53 +0000
Message-ID: <364323.c2635240788@nixpkgs.nixlore.dev>
In-Reply-To: <364323@nixpkgs.nixlore.dev>
References: <364323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364323#issuecomment-2635240788
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but this is due to the package using an alias that is not supported by tailwind anymore, and was presumably kept around as a compatibility shim. I mean this is not a tailwindcss issue, but an issue on the part of the haskell package that breaks because of this.
