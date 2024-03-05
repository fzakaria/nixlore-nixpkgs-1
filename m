From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: check validity of config file
Date: Tue, 05 Mar 2024 07:08:35 +0000
Message-ID: <287299.c1978091958@nixpkgs.nixlore.dev>
In-Reply-To: <287299@nixpkgs.nixlore.dev>
References: <287299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287299#issuecomment-1978091958
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar issue: when specifying an interface name instead of an IP for the interface option, checkconf wants to verify that the interface exists, which isn't the case in the sandbox.
