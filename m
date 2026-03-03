From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gollum: make preStart conditional
Date: Tue, 03 Mar 2026 00:07:37 +0000
Message-ID: <374981.c3987761506@nixpkgs.nixlore.dev>
In-Reply-To: <374981@nixpkgs.nixlore.dev>
References: <374981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374981#issuecomment-3987761506
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless there is another valid usecase not covered by checking for `.git`, I'd decide at runtime. If people really need it they can always mkForce the preStart attribute.
