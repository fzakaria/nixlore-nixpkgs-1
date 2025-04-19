From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nightlight: init
Date: Sat, 19 Apr 2025 22:21:36 +0000
Message-ID: <400178.c2816887843@nixpkgs.nixlore.dev>
In-Reply-To: <400178@nixpkgs.nixlore.dev>
References: <400178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400178#issuecomment-2816887843
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aspauldingcode to answer you question, the process is:
1. set `cargoHash` to an empty string.
2. Build your package with `nix-build`. It will fail, and the failure message will contain the computed hash.
3. Paste the computed hash into `cargoHash`
4. Build again and it should work.
