From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {segger-jlink,nrfconnect,nrf-command-line-tools}: drop
Date: Tue, 05 Nov 2024 18:57:36 +0000
Message-ID: <353880.c2457937399@nixpkgs.nixlore.dev>
In-Reply-To: <353880@nixpkgs.nixlore.dev>
References: <353880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353880#issuecomment-2457937399
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that they’re useful, but all software in the tree poses a maintenance burden and a potential risk to users, and we have to consider those factors as well; keeping around software with CVEs from 2009 and upstreams that don’t care about that isn’t conducive to maintaining a healthy and cohesive package set. If upstream update to a supported Qt that would be great and I’d happy to see the package return. In the meantime, I have no desire to stop people using this software, but I think [a third‐party repository](https://github.com/NixOS/nixpkgs/pull/214195#issuecomment-2457912599) is the best way to handle the situation; Nix makes it easy to package and use out‐of‐tree software even if it doesn’t meet Nixpkgs standards for whatever reason.

> Also, re: headless versions - even the core JLinkExe needs QT4 to display a license prompt window.

The `segger-jlink-headless` package doesn’t depend on Qt at all; are you saying it’s currently broken?
