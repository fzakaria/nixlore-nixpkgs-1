From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Mon, 29 Jan 2024 16:43:48 +0000
Message-ID: <284507.r1849115728@nixpkgs.nixlore.dev>
In-Reply-To: <284507@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#pullrequestreview-1849115728
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like how this cleanup makes it easier to keep track of all the nvidia dependencies.

One thing I'd like to add is that some sort of integration test would probably be a good idea. I'm not sure whether this is possible as they'd probably have to run in a NixOS VM though.

@SomeoneSerge Might have some comments on the new layout of the `package.nix`/`default.nix` files.
