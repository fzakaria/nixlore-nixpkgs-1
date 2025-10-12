From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotlsaflare: init at 2.7.2
Date: Sun, 12 Oct 2025 18:00:01 +0000
Message-ID: <389882.c3395114380@nixpkgs.nixlore.dev>
In-Reply-To: <389882@nixpkgs.nixlore.dev>
References: <389882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389882#issuecomment-3395114380
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would you like to add a nixos module for this? :)

It's not really something I'm interested in writing and maintaining. I don't even have a good idea of that the configuration API would look like, since it would have to integrate with the acme module on a per-cert/domain level. Personally I just threw it into `security.acme.certs."*".postRun` and forgot about it.
