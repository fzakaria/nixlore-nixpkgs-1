From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jextract: 2024-03-13 -> 2025-01-22 (JDK 23)
Date: Fri, 21 Feb 2025 23:09:01 +0000
Message-ID: <384028.c2675796165@nixpkgs.nixlore.dev>
In-Reply-To: <384028@nixpkgs.nixlore.dev>
References: <384028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384028#issuecomment-2675796165
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone wants to test the build (and you have a flakes-enabled nix) you can use:
```
nix build github:msgilligan/nixpkgs/4e0a1d36bbda831c24a3558e062c7d73ffb3deb0#jextract
```
