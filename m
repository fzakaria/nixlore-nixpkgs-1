From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] signal-desktop: 7.0.0 -> 7.2.1, -beta: 6.44.0-beta.1 -> 7.3.0-beta.1
Date: Wed, 27 Mar 2024 18:45:52 +0000
Message-ID: <294148.c2023702669@nixpkgs.nixlore.dev>
In-Reply-To: <294148@nixpkgs.nixlore.dev>
References: <294148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294148#issuecomment-2023702669
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.signal-desktop` hangs at `waiting for File Edit View Window Help to appear on screen`, but this is also the case on release-23.11: https://hydra.nixos.org/build/254321770. I tested it manually and it seems to open successfully.
