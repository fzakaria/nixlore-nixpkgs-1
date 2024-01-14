From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: fix build with new gcc and libxml
Date: Sun, 14 Jan 2024 12:07:21 +0000
Message-ID: <280626.c1890933710@nixpkgs.nixlore.dev>
In-Reply-To: <280626@nixpkgs.nixlore.dev>
References: <280626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280626#issuecomment-1890933710
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're trying to run the `zeroad-unwrapped` package; can you try running `nix-build -A zeroad` and running the `0ad` executable from that?

The executable from `zeroad-unwrapped` also segfaults for me, the one from the `zeroad` works. (i'm not sure why nixpkgs-review didn't try to build the `zeroad` package though...)
