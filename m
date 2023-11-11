From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate: does not build on master due to duplicated opencv dependency
Date: Sat, 11 Nov 2023 10:51:10 +0000
Message-ID: <266839.c1806782243@nixpkgs.nixlore.dev>
In-Reply-To: <266839@nixpkgs.nixlore.dev>
References: <266839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266839#issuecomment-1806782243
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the derivation for frigate overrides opencv to use specifically 4.5.5, but then there's some other dependency that pulls in the regular nixpkgs opencv.
