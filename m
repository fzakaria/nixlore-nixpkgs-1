From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] cargo-{audit,c,clone}: migrate to new apple-sdk pattern
Date: Thu, 28 Nov 2024 06:16:23 +0000
Message-ID: <359737.c2505339511@nixpkgs.nixlore.dev>
In-Reply-To: <359737@nixpkgs.nixlore.dev>
References: <359737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359737#issuecomment-2505339511
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you check if the OpenSSL dependencies here can be conditioned on `!stdenv.hostPlatform.isDarwin`? Often the `Security` dependency is for native TLS that doesn’t depend on OpenSSL.
