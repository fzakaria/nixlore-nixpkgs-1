From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyqt6: 6.5.2 -> 6.6.0
Date: Tue, 21 Nov 2023 00:37:34 +0000
Message-ID: <264877.c1820030176@nixpkgs.nixlore.dev>
In-Reply-To: <264877@nixpkgs.nixlore.dev>
References: <264877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264877#issuecomment-1820030176
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Build_ closure specifically, as the mixer is fully separated into a `bin` output which is not actually referenced by most consumers.
