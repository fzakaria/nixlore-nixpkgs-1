From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver-bin: 24.0.4 -> 24.0.5
Date: Fri, 24 May 2024 08:35:51 +0000
Message-ID: <313021.c2128937295@nixpkgs.nixlore.dev>
In-Reply-To: <313021@nixpkgs.nixlore.dev>
References: <313021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313021#issuecomment-2128937295
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke aarch64 build because it didn't update the hash: https://hydra.nixos.org/build/260829295.
