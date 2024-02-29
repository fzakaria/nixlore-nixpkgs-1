From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: pull upstream flake changes
Date: Thu, 29 Feb 2024 00:42:39 +0000
Message-ID: <289513.rc1506842994@nixpkgs.nixlore.dev>
In-Reply-To: <289513.rc1503406942@nixpkgs.nixlore.dev>
References: <289513@nixpkgs.nixlore.dev> <289513.rc1503406942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289513#discussion_r1506842994
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -146,7 +156,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      license = licenses.mit;

I was a little lazy, and wasn't 100% sure it was going to be accepted. I wanted to make the smallest change possible. How about we do that in a follow up PR ?
