From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: allow merging identical option definitions
Date: Thu, 23 May 2024 11:03:16 +0000
Message-ID: <261659.c2126829312@nixpkgs.nixlore.dev>
In-Reply-To: <261659@nixpkgs.nixlore.dev>
References: <261659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261659#issuecomment-2126829312
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a good idea, but this appears to cause an ofborg eval failure. Maybe something is relying on the current behavior.
