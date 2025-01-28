From: "derekcollison" <derekcollison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: fix config validation to avoid check at build time
Date: Tue, 28 Jan 2025 20:14:02 +0000
Message-ID: <375886.c2619967386@nixpkgs.nixlore.dev>
In-Reply-To: <375886@nixpkgs.nixlore.dev>
References: <375886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375886#issuecomment-2619967386
X-GitHub-Login: derekcollison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The server itself when start can be asked to test and check a config with `-t`, so `./nats-server -c myconfig.conf -t` might help here.
