From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresql: 13.18 -> 13.20, 14.15 -> 14.17, 15.10 -> 15.12, 16.6 -> 16.8, 17.2 -> 17.4
Date: Thu, 20 Feb 2025 21:17:51 +0000
Message-ID: <382282.c2672704831@nixpkgs.nixlore.dev>
In-Reply-To: <382282@nixpkgs.nixlore.dev>
References: <382282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382282#issuecomment-2672704831
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build passes for me. Maybe it really is flaky.

Pretty sure I know why this happens now: https://github.com/NixOS/nixpkgs/issues/371242#issuecomment-2672697582

If this comes up, the build needs to happen on a different builder, or manual intervention on the builder is required to clean those shared memory segments up - until we can figure out how to prevent that from happening...
