From: "mholt" <mholt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/caddy: Caddy puts state in /var/lib/caddy/{.local/share/caddy,.config/caddy}
Date: Thu, 13 Jun 2024 12:19:53 +0000
Message-ID: <289153.c2165496520@nixpkgs.nixlore.dev>
In-Reply-To: <289153@nixpkgs.nixlore.dev>
References: <289153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289153#issuecomment-2165496520
X-GitHub-Login: mholt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The former is because this is created before the config is loaded

To clarify, the instance ID is loaded from the file system, regardless of configured storage. Caddy does not load the instance ID from the configured storage.
