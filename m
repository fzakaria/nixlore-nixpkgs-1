From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dependency-track: 4.12.5 -> 4.12.6
Date: Fri, 28 Feb 2025 18:27:13 +0000
Message-ID: <385839.c2691293251@nixpkgs.nixlore.dev>
In-Reply-To: <385839@nixpkgs.nixlore.dev>
References: <385839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385839#issuecomment-2691293251
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did test the package locally and it works. The `passthru.tests.dependency-track` fails here as well, but I don't immediately see why. The service is running but the port shows a 503. The journal only shows the first line of expected info log (`INFO [EmbeddedJettyServer]`), not even the `INFO [Config]`. Is this a new failure?
