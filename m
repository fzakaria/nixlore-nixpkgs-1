From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.imageio: 2.32.0 -> 2.33.0
Date: Tue, 21 Nov 2023 13:56:23 +0000
Message-ID: <268651.c1820973797@nixpkgs.nixlore.dev>
In-Reply-To: <268651@nixpkgs.nixlore.dev>
References: <268651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268651#issuecomment-1820973797
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most straight forward way to find out what test is crashing is to add verbosity to `pytestFlagsArray`.
