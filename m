From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: init
Date: Thu, 02 Nov 2023 10:41:56 +0000
Message-ID: <264331.c1790484883@nixpkgs.nixlore.dev>
In-Reply-To: <264331@nixpkgs.nixlore.dev>
References: <264331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264331#issuecomment-1790484883
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The nix-daemon.nix uses `unitConfig.RequiresMountsFor = "/nix/store";` , should we do the same for `/gnu/store` ?

- And more of a general guix usage question, how are channels handled? The package already comes with some channels bundled?
