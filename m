From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/samba, kdePackages.kdenetwork-filesharing: wire up usershares
Date: Fri, 12 Sep 2025 14:35:23 +0000
Message-ID: <355031.c3285544584@nixpkgs.nixlore.dev>
In-Reply-To: <355031@nixpkgs.nixlore.dev>
References: <355031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355031#issuecomment-3285544584
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also need `services.samba.usershares.enable = true`.
