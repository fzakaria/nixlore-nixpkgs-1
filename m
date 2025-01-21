From: "danobi" <danobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: Use https by default for caddy
Date: Tue, 21 Jan 2025 01:02:39 +0000
Message-ID: <375375.c2603428766@nixpkgs.nixlore.dev>
In-Reply-To: <375375@nixpkgs.nixlore.dev>
References: <375375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375375#issuecomment-2603428766
X-GitHub-Login: danobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I was hitting https://github.com/NixOS/nixpkgs/issues/337982. Had to add `-k` to work around (I think it's a workaround).
