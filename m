From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ollama rocm broken for RX 6900 XT.
Date: Mon, 29 Dec 2025 21:03:38 +0000
Message-ID: <375910.c3697539758@nixpkgs.nixlore.dev>
In-Reply-To: <375910@nixpkgs.nixlore.dev>
References: <375910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375910#issuecomment-3697539758
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However I noticed that setting `services.ollama.pkg = pkgs.ollama-rocm;` does not work.

@fazo96 The option is `services.ollama.package`, not `services.ollama.pkg`. That is, `package` not `pkg`. If you are using the latest stable version of NixOS (25.11), `services.ollama.package = pkgs.ollama-rocm;` should now use rocm as expected.
