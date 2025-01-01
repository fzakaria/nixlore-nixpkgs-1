From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: add credentials file option
Date: Wed, 01 Jan 2025 20:56:51 +0000
Message-ID: <356919.c2567143723@nixpkgs.nixlore.dev>
In-Reply-To: <356919@nixpkgs.nixlore.dev>
References: <356919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356919#issuecomment-2567143723
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rather store the generated file in the runtime directory. That way it does not exist outside of the lifecycle of the service.

This is my proposed change:
https://github.com/squalus/nixpkgs/commit/e661525126c681276009874a223810b4ed1f221f
