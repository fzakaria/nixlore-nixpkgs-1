From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/maubot: init
Date: Tue, 28 Nov 2023 13:39:28 +0000
Message-ID: <265368.c1829867583@nixpkgs.nixlore.dev>
In-Reply-To: <265368@nixpkgs.nixlore.dev>
References: <265368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265368#issuecomment-1829867583
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just added `chmod 640 "${cfg.extraConfigFile}"` to preStart
