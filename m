From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.solax_modbus: fix incompatibility with latest pymodbus version
Date: Sun, 11 May 2025 14:21:24 +0000
Message-ID: <406185.c2869896676@nixpkgs.nixlore.dev>
In-Reply-To: <406185@nixpkgs.nixlore.dev>
References: <406185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406185#issuecomment-2869896676
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Won't that break the package that non-Nix users use? Or can I somehow also change the version of `pymodbus` that `solax_modbus` wants to use?
