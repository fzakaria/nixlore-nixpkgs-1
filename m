From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce devtools 3.1.3 bsdmake
Date: Mon, 03 Jun 2024 13:06:21 +0000
Message-ID: <272998.c2145158411@nixpkgs.nixlore.dev>
In-Reply-To: <272998@nixpkgs.nixlore.dev>
References: <272998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272998#issuecomment-2145158411
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can actually drop this. It's only used in `adv_cmds/boot.nix`, which isn't actually used anywhere AFAICT.
