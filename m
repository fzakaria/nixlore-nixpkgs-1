From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkKdeDerivation: provide proper stdenv when asked for
Date: Mon, 06 Jan 2025 14:53:01 +0000
Message-ID: <371444.c2573275745@nixpkgs.nixlore.dev>
In-Reply-To: <371444@nixpkgs.nixlore.dev>
References: <371444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371444#issuecomment-2573275745
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably should use `lib.dontRecurseIntoAttrs`?

![image](https://github.com/user-attachments/assets/b7f876e9-1a1d-47cb-8243-79327d4d7477)
