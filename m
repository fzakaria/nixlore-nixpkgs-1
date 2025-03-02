From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: (services.firefox-syncserver) add mysql expectations
Date: Sun, 02 Mar 2025 22:31:43 +0000
Message-ID: <385919.c2692942100@nixpkgs.nixlore.dev>
In-Reply-To: <385919@nixpkgs.nixlore.dev>
References: <385919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385919#issuecomment-2692942100
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @azban! It looks like the NixOS module already does this: https://github.com/NixOS/nixpkgs/blob/beb9682f36d9bcc497f6bc0b6109df143939f69d/nixos/modules/services/networking/firefox-syncserver.nix#L248-L259

It seems like something else could've gone wrong on your system. It seems likely that mariadb could've shut down / stopped accepting connections, and adding that to your config triggered it to restart.

Thanks for trying to upstream fixes though! It's a good habit to have.
