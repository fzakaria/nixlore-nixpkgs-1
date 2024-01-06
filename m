From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: make state directory configurable
Date: Sat, 06 Jan 2024 19:17:49 +0000
Message-ID: <278811.c1879791714@nixpkgs.nixlore.dev>
In-Reply-To: <278811@nixpkgs.nixlore.dev>
References: <278811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278811#issuecomment-1879791714
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In fact, I wonder whether it could run as DynamicUser, which would conflict with this change.

does it? (I'm not too familiar with the intricacies here, but just setting `DynamicUser = true` & using a custom stateDir on the nixos test still appears to run through fine)
