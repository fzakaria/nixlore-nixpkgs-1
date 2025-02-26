From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roomarranger: init at 10.0.1
Date: Wed, 26 Feb 2025 19:37:16 +0000
Message-ID: <384740.r2645625416@nixpkgs.nixlore.dev>
In-Reply-To: <384740@nixpkgs.nixlore.dev>
References: <384740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384740#pullrequestreview-2645625416
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good start! This needs some cleanup, there appear to be a bunch of extraneous libraries included in the build and a bunch of `.so` files from other libraries included in the output -- I think we want to try to use libraries from Nixpkgs if at all possible.
