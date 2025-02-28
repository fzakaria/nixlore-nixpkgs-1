From: "nobodyinperson" <nobodyinperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: add TLS ALPN challenge
Date: Fri, 28 Feb 2025 09:30:07 +0000
Message-ID: <340136.c2690158657@nixpkgs.nixlore.dev>
In-Reply-To: <340136@nixpkgs.nixlore.dev>
References: <340136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340136#issuecomment-2690158657
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here someone put SSL on a different port, but putting lego on a different port sounds way more elegant. That'll be `--tls.port`, right?

https://serverfault.com/a/958868
