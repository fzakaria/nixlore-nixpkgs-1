From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ollama rocm broken for RX 6900 XT.
Date: Tue, 11 Feb 2025 07:13:37 +0000
Message-ID: <375910.c2649990870@nixpkgs.nixlore.dev>
In-Reply-To: <375910@nixpkgs.nixlore.dev>
References: <375910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375910#issuecomment-2649990870
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been working for me recently. However I noticed that setting `services.ollama.pkg = pkgs.ollama-rocm;` does not work. Instead I have to set `services.ollama.acceleration = "rocm";` and leave the default setting for `pkg` and then it works.

I have a 6900 XT. I am also setting `rocmOverrideGfx = "10.3.0";`
