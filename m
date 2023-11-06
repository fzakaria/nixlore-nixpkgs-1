From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: Set systemd unit to restart on-failure
Date: Mon, 06 Nov 2023 18:23:37 +0000
Message-ID: <265465.r1715904970@nixpkgs.nixlore.dev>
In-Reply-To: <265465@nixpkgs.nixlore.dev>
References: <265465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265465#pullrequestreview-1715904970
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> This is what's recommended by systemd for long-running services and helps with recovering from crashes (which in my case also include crashes from temporarily misbehaving Caddy plugins).

Please see https://github.com/caddyserver/dist/issues/102#issuecomment-1665641890
