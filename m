From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] OpenSSL maintenance 2024/09
Date: Sun, 15 Sep 2024 15:38:34 +0000
Message-ID: <339614.c2351646242@nixpkgs.nixlore.dev>
In-Reply-To: <339614@nixpkgs.nixlore.dev>
References: <339614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339614#issuecomment-2351646242
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenSSL 3.x is supposed to be API- and ABI-stable. If a package pins the version, that’s a problem with the package. If OpenSSL breaks API, that’s an upstream bug. I’m all for doing what every other package ecosystem seemingly does, which is ship the latest OpenSSL by default. Both MacPorts and Homebrew ship OpenSSL 3.3. Homebrew also offers OpenSSL 3.0 as a separate package in case something really needs it.

https://openssl-library.org/policies/technical/stable-release-updates/
