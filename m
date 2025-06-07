From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_quantum: init at 3.3.2
Date: Sat, 07 Jun 2025 01:29:05 +0000
Message-ID: <364167.c2951410379@nixpkgs.nixlore.dev>
In-Reply-To: <364167@nixpkgs.nixlore.dev>
References: <364167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364167#issuecomment-2951410379
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only issue I have is with the handling of the config, which is not the nicest way to handle the config, but because it's a nonstandard format I don't see a better way.

Is it not just an INI with a global section?
