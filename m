From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alloy: add environmentFile option
Date: Thu, 05 Jun 2025 12:56:18 +0000
Message-ID: <405269.c2944181236@nixpkgs.nixlore.dev>
In-Reply-To: <405269@nixpkgs.nixlore.dev>
References: <405269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405269#issuecomment-2944181236
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not 100% convinced we should (re-)expose every systemd option in the new config namespace, and people can just use `systemd.services.$name.serviceConfig.xxx` directly, but I also don't see this specific addition to make the situation worse, so merged :laughing:
