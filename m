From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ollama: smaller cuda plus minor simplifications
Date: Fri, 05 Jul 2024 10:17:02 +0000
Message-ID: <324659.rc1666628147@nixpkgs.nixlore.dev>
In-Reply-To: <324659.rc1666046092@nixpkgs.nixlore.dev>
References: <324659@nixpkgs.nixlore.dev> <324659.rc1666046092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324659#discussion_r1666628147
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix

I pushed a few commits, give them a look, tell me what you think.

I don't want to inline `vendorHash` because I want to keep `version`, `src`, `vendorHash`, and `llamacppPatches` together to make updating the ollama version easier, and make it harder to forget or miss something.
