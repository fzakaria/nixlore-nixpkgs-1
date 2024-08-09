From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra: 2024-08-20 -> 2024-08-21; nixos/hydra: use configured compression in hydra-compress-logs service
Date: Fri, 09 Aug 2024 14:36:20 +0000
Message-ID: <333212.c2278096381@nixpkgs.nixlore.dev>
In-Reply-To: <333212@nixpkgs.nixlore.dev>
References: <333212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333212#issuecomment-2278096381
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found my miss understanding. I first tried to find files with the zstd extension and thought it wouldn't work but the zst extension is actually used.
